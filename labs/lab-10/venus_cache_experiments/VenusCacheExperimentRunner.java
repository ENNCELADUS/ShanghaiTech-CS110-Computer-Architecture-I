import venusbackend.riscv.Address;
import venusbackend.riscv.MemSize;
import venusbackend.simulator.cache.BlockReplacementPolicy;
import venusbackend.simulator.cache.CacheHandler;
import venusbackend.simulator.cache.PlacementPolicy;

public final class VenusCacheExperimentRunner {
    private static final int BASE = 0x10010000;

    private VenusCacheExperimentRunner() {
    }

    private static Address wordAddress(int address) {
        return new Address(Integer.valueOf(address), MemSize.WORD);
    }

    private static void touch(CacheHandler cache, int address) {
        cache.read(wordAddress(address));
    }

    private static void runPattern(CacheHandler cache, int rows, int cols, int reps, int mode) {
        for (int rep = 0; rep < reps; rep++) {
            if (mode == 0) {
                int elements = rows * cols;
                for (int idx = 0; idx < elements; idx++) {
                    int record = BASE + idx * 8;
                    touch(cache, record);
                    touch(cache, record + 4);
                }
            } else if (mode == 1) {
                int rowStride = cols * 8;
                for (int c = 0; c < cols; c++) {
                    int columnBase = BASE + c * 8;
                    for (int r = 0; r < rows; r++) {
                        int record = columnBase + r * rowStride;
                        touch(cache, record);
                        touch(cache, record + 4);
                    }
                }
            } else if (mode == 2) {
                int elements = rows * cols;
                for (int idx = 0; idx < elements; idx++) {
                    int record = BASE + idx * 80;
                    touch(cache, record);
                    touch(cache, record + 32);
                    touch(cache, record + 64);
                }
            } else if (mode == 3) {
                int elements = rows * cols;
                for (int idx = 0; idx < elements; idx++) {
                    int record = BASE + idx * 12;
                    touch(cache, record);
                    touch(cache, record + 4);
                    touch(cache, record + 8);
                }
            } else {
                throw new IllegalArgumentException("unknown mode: " + mode);
            }
        }
    }

    private static CacheHandler makeCache(int blockSize, int blocks, PlacementPolicy placement,
                                          int associativity) {
        CacheHandler cache = new CacheHandler(1);
        cache.attach(false);
        cache.setCacheBlockSize(blockSize);
        cache.setNumberOfBlocks(blocks);
        cache.setBlockRepPolicy(BlockReplacementPolicy.LRU);
        cache.setPlacementPol(placement);
        if (placement == PlacementPolicy.NWAY_SET_ASSOCIATIVE) {
            cache.setAssociativity(associativity, false);
        }
        cache.reset(true);
        cache.attach(true);
        return cache;
    }

    private static void runCase(String scenario, String run, int rows, int cols, int reps, int mode,
                                PlacementPolicy placement, int associativity) {
        CacheHandler cache = makeCache(16, 16, placement, associativity);
        runPattern(cache, rows, cols, reps, mode);
        int hits = cache.getHitCount();
        int misses = cache.getMissCount();
        int accesses = cache.memoryAccessCount();
        System.out.printf(
                "%s,%s,rows=%d,cols=%d,reps=%d,mode=%d,placement=%s,assoc=%d,accesses=%d,hits=%d,misses=%d,hit_rate=%.6f,miss_rate=%.6f%n",
                scenario, run, rows, cols, reps, mode, placement, cache.associativity(), accesses, hits, misses,
                cache.getHitRate(), cache.getMissRate());
    }

    public static void main(String[] args) {
        runCase("scenario1_execution_order", "A_row_major_packed", 16, 16, 1, 0,
                PlacementPolicy.DIRECT_MAPPING, 1);
        runCase("scenario1_execution_order", "B_col_major_packed", 16, 16, 1, 1,
                PlacementPolicy.DIRECT_MAPPING, 1);

        runCase("scenario2_data_layout", "A_row_major_padded", 16, 16, 1, 2,
                PlacementPolicy.DIRECT_MAPPING, 1);
        runCase("scenario2_data_layout", "B_row_major_compact", 16, 16, 1, 3,
                PlacementPolicy.DIRECT_MAPPING, 1);

        runCase("scenario3_associativity", "A_direct_mapped", 16, 16, 1, 1,
                PlacementPolicy.DIRECT_MAPPING, 1);
        runCase("scenario3_associativity", "B_2_way_set_associative", 16, 16, 1, 1,
                PlacementPolicy.NWAY_SET_ASSOCIATIVE, 2);
        runCase("scenario3_associativity", "C_fully_associative", 16, 16, 1, 1,
                PlacementPolicy.FULLY_ASSOCIATIVE, 16);
    }
}
