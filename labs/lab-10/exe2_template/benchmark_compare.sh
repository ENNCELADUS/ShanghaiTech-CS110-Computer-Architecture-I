#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 8 ]; then
    echo "Usage: ./benchmark_compare.sh <exe_a> <out_a> <exe_b> <out_b> <rows> <cols> <rep_count> <trials>" >&2
    exit 1
fi

exe_a="$1"
out_a="$2"
exe_b="$3"
out_b="$4"
rows="$5"
cols="$6"
rep_count="$7"
trials="$8"

times_a=()
times_b=()
rates_a=()
rates_b=()
throughputs_a=()
throughputs_b=()

extract_metric() {
    local log="$1"
    local pattern="$2"
    local field_index="$3"
    local value

    value=$(printf "%s\n" "$log" | awk -v pattern="$pattern" -v field_index="$field_index" '
        $0 ~ pattern { print $field_index }
    ')
    if [ -z "$value" ]; then
        echo "Failed to parse metric for pattern: $pattern" >&2
        exit 1
    fi
    printf "%s\n" "$value"
}

average_times() {
    printf "%s\n" "$@" | awk '
    {
        sum += $1
    }
    END {
        if (NR == 0) {
            exit 1
        }
        printf "%.6f\n", sum / NR
    }'
}

warmup_a=$(./"$exe_a" "$out_a" "$rows" "$cols" "$rep_count")
warmup_b=$(./"$exe_b" "$out_b" "$rows" "$cols" "$rep_count")
printf "%s warmup: %s\n" "$exe_a" "$(extract_metric "$warmup_a" '^qam demodulation time:' 4)"
printf "%s warmup: %s\n" "$exe_b" "$(extract_metric "$warmup_b" '^qam demodulation time:' 4)"

for trial in $(seq 1 "$trials"); do
    if [ $((trial % 2)) -eq 1 ]; then
        log_a=$(./"$exe_a" "$out_a" "$rows" "$cols" "$rep_count")
        time_a=$(extract_metric "$log_a" '^qam demodulation time:' 4)
        rate_a=$(extract_metric "$log_a" '^qam symbol rate:' 4)
        throughput_a=$(extract_metric "$log_a" '^qam communication throughput:' 4)
        log_b=$(./"$exe_b" "$out_b" "$rows" "$cols" "$rep_count")
        time_b=$(extract_metric "$log_b" '^qam demodulation time:' 4)
        rate_b=$(extract_metric "$log_b" '^qam symbol rate:' 4)
        throughput_b=$(extract_metric "$log_b" '^qam communication throughput:' 4)
    else
        log_b=$(./"$exe_b" "$out_b" "$rows" "$cols" "$rep_count")
        time_b=$(extract_metric "$log_b" '^qam demodulation time:' 4)
        rate_b=$(extract_metric "$log_b" '^qam symbol rate:' 4)
        throughput_b=$(extract_metric "$log_b" '^qam communication throughput:' 4)
        log_a=$(./"$exe_a" "$out_a" "$rows" "$cols" "$rep_count")
        time_a=$(extract_metric "$log_a" '^qam demodulation time:' 4)
        rate_a=$(extract_metric "$log_a" '^qam symbol rate:' 4)
        throughput_a=$(extract_metric "$log_a" '^qam communication throughput:' 4)
    fi

    times_a+=("$time_a")
    times_b+=("$time_b")
    rates_a+=("$rate_a")
    rates_b+=("$rate_b")
    throughputs_a+=("$throughput_a")
    throughputs_b+=("$throughput_b")
    printf "%s trial %d: %s\n" "$exe_a" "$trial" "$time_a"
    printf "%s trial %d: %s\n" "$exe_b" "$trial" "$time_b"
done

avg_a=$(average_times "${times_a[@]}")
avg_b=$(average_times "${times_b[@]}")
avg_rate_a=$(average_times "${rates_a[@]}")
avg_rate_b=$(average_times "${rates_b[@]}")
avg_throughput_a=$(average_times "${throughputs_a[@]}")
avg_throughput_b=$(average_times "${throughputs_b[@]}")

printf "%s average demodulation time: %s\n" "$exe_a" "$avg_a"
printf "%s average demodulation time: %s\n" "$exe_b" "$avg_b"
printf "%s average symbol rate: %s Msymbol/s\n" "$exe_a" "$avg_rate_a"
printf "%s average symbol rate: %s Msymbol/s\n" "$exe_b" "$avg_rate_b"
printf "%s average communication throughput: %s MB/s\n" "$exe_a" "$avg_throughput_a"
printf "%s average communication throughput: %s MB/s\n" "$exe_b" "$avg_throughput_b"
