; ModuleID = 'bootstrap/stage2/src/codegen/stdlib_registry.vl'
source_filename = "bootstrap/stage2/src/codegen/stdlib_registry.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"math\00" }>
@.vstr.1 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"collections\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"io\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fs\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"hash\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unicode\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"time\00" }>
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"json\00" }>
@.vstr.8 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"json_error\00" }>
@.vstr.9 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"json_object\00" }>
@.vstr.10 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"json_naive\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"math\00" }>
@.vstr.12 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"collections\00" }>
@.vstr.13 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"io\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fs\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"hash\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unicode\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"time\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"json\00" }>
@.vstr.19 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"json_error\00" }>
@.vstr.20 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"json_object\00" }>
@.vstr.21 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"json_naive\00" }>
@.vstr.22 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"math_abs\00" }>
@.vstr.23 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"math_min\00" }>
@.vstr.24 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"math_max\00" }>
@.vstr.25 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"math_clamp\00" }>
@.vstr.26 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"math_pow\00" }>
@.vstr.27 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"math_sqrt_int\00" }>
@.vstr.28 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"math_gcd\00" }>
@.vstr.29 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"math_lcm\00" }>
@.vstr.30 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"math_is_prime\00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"math_log2\00" }>
@.vstr.32 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"math_is_power_of_two\00" }>
@.vstr.33 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"math_next_power_of_two\00" }>
@.vstr.34 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"math_count_bits\00" }>
@.vstr.35 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"math_leading_zeros\00" }>
@.vstr.36 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"math_align_up\00" }>
@.vstr.37 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"math_align_down\00" }>
@.vstr.38 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"math_range_create\00" }>
@.vstr.39 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"math_range_contains\00" }>
@.vstr.40 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"math_range_count\00" }>
@.vstr.41 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"math_saturating_add\00" }>
@.vstr.42 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"math_saturating_sub\00" }>
@.vstr.43 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"math_saturating_mul\00" }>
@.vstr.44 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"coll_simple_hash\00" }>
@.vstr.45 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"coll_default_config\00" }>
@.vstr.46 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"coll_set_create\00" }>
@.vstr.47 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"coll_set_has\00" }>
@.vstr.48 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"coll_set_add\00" }>
@.vstr.49 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"coll_set_remove\00" }>
@.vstr.50 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"coll_set_count\00" }>
@.vstr.51 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"coll_queue_create\00" }>
@.vstr.52 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"coll_queue_push\00" }>
@.vstr.53 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"coll_queue_peek\00" }>
@.vstr.54 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"coll_queue_pop\00" }>
@.vstr.55 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"coll_queue_count\00" }>
@.vstr.56 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"coll_ring_create\00" }>
@.vstr.57 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"coll_ring_full\00" }>
@.vstr.58 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"coll_ring_count\00" }>
@.vstr.59 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"coll_ring_push\00" }>
@.vstr.60 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"coll_ring_pop\00" }>
@.vstr.61 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"coll_stats_create\00" }>
@.vstr.62 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"coll_format_stats_text\00" }>
@.vstr.63 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"io_default_config\00" }>
@.vstr.64 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"io_create_config\00" }>
@.vstr.65 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"io_validate_config\00" }>
@.vstr.66 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"io_config_describe\00" }>
@.vstr.67 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"io_buffer_create\00" }>
@.vstr.68 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"io_buffer_write_byte\00" }>
@.vstr.69 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"io_buffer_read_byte\00" }>
@.vstr.70 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"io_buffer_remaining\00" }>
@.vstr.71 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"io_buffer_count\00" }>
@.vstr.72 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"io_buffer_is_empty\00" }>
@.vstr.73 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"io_buffer_is_full\00" }>
@.vstr.74 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"io_buffer_reset\00" }>
@.vstr.75 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"io_line_reader_create\00" }>
@.vstr.76 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"io_line_reader_feed\00" }>
@.vstr.77 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"io_line_reader_count\00" }>
@.vstr.78 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"io_line_reader_set_eof\00" }>
@.vstr.79 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"io_write_stats_create\00" }>
@.vstr.80 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"io_record_write\00" }>
@.vstr.81 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"io_record_flush\00" }>
@.vstr.82 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"io_record_error\00" }>
@.vstr.83 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"io_error_name\00" }>
@.vstr.84 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"io_result_ok\00" }>
@.vstr.85 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"io_result_err\00" }>
@.vstr.86 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"io_format_stats_text\00" }>
@.vstr.87 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"io_format_stats_json\00" }>
@.vstr.88 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"fs_path_join\00" }>
@.vstr.89 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"fs_path_is_absolute\00" }>
@.vstr.90 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"fs_path_dirname\00" }>
@.vstr.91 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"fs_path_basename\00" }>
@.vstr.92 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"fs_path_extension\00" }>
@.vstr.93 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"fs_path_stem\00" }>
@.vstr.94 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"fs_path_normalize\00" }>
@.vstr.95 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"fs_is_hidden\00" }>
@.vstr.96 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"fs_path_has_component\00" }>
@.vstr.97 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"fs_path_info\00" }>
@.vstr.98 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"fs_permission_check\00" }>
@.vstr.99 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"fs_permission_string\00" }>
@.vstr.100 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"fs_file_type_name\00" }>
@.vstr.101 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"fs_size_format\00" }>
@.vstr.102 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"fs_error_name\00" }>
@.vstr.103 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"fs_file_info_describe\00" }>
@.vstr.104 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"fs_mime_from_ext\00" }>
@.vstr.105 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"hash_fnv1a\00" }>
@.vstr.106 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"hash_djb2\00" }>
@.vstr.107 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"hash_sdbm\00" }>
@.vstr.108 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"hash_combine\00" }>
@.vstr.109 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"hash_string\00" }>
@.vstr.110 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"hash_i64\00" }>
@.vstr.111 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"hash_state_create\00" }>
@.vstr.112 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"hash_state_update\00" }>
@.vstr.113 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"hash_state_finish\00" }>
@.vstr.114 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"hash_intern_create\00" }>
@.vstr.115 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"hash_intern_add\00" }>
@.vstr.116 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"hash_intern_has\00" }>
@.vstr.117 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"hash_intern_count\00" }>
@.vstr.118 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"hash_algorithm_name\00" }>
@.vstr.119 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"hash_default_config\00" }>
@.vstr.120 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"hash_format_state_text\00" }>
@.vstr.121 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"uni_is_ascii_byte\00" }>
@.vstr.122 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"uni_is_ascii\00" }>
@.vstr.123 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"uni_is_alpha\00" }>
@.vstr.124 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"uni_is_digit\00" }>
@.vstr.125 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"uni_is_alnum\00" }>
@.vstr.126 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"uni_is_space\00" }>
@.vstr.127 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"uni_is_upper\00" }>
@.vstr.128 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"uni_is_lower\00" }>
@.vstr.129 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"uni_to_upper\00" }>
@.vstr.130 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"uni_to_lower\00" }>
@.vstr.131 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"uni_utf8_byte_length\00" }>
@.vstr.132 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"uni_analyze\00" }>
@.vstr.133 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"uni_byte_count\00" }>
@.vstr.134 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"uni_trim_left\00" }>
@.vstr.135 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"uni_trim_right\00" }>
@.vstr.136 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"uni_trim\00" }>
@.vstr.137 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"uni_starts_with\00" }>
@.vstr.138 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"uni_ends_with\00" }>
@.vstr.139 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"uni_index_of\00" }>
@.vstr.140 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"uni_contains\00" }>
@.vstr.141 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"uni_char_class_name\00" }>
@.vstr.142 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"uni_count_bytes_matching\00" }>
@.vstr.143 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"time_duration_from_ns\00" }>
@.vstr.144 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"time_duration_from_us\00" }>
@.vstr.145 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"time_duration_from_ms\00" }>
@.vstr.146 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"time_duration_from_secs\00" }>
@.vstr.147 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"time_duration_to_ns\00" }>
@.vstr.148 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"time_duration_to_ms\00" }>
@.vstr.149 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"time_duration_to_secs\00" }>
@.vstr.150 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"time_duration_add\00" }>
@.vstr.151 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"time_duration_is_zero\00" }>
@.vstr.152 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"time_duration_format\00" }>
@.vstr.153 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"time_is_leap_year\00" }>
@.vstr.154 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"time_days_in_month\00" }>
@.vstr.155 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"time_format_timestamp\00" }>
@.vstr.156 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"json_value_kind_name\00" }>
@.vstr.157 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"jv_is_null\00" }>
@.vstr.158 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"jv_is_bool\00" }>
@.vstr.159 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"jv_is_int\00" }>
@.vstr.160 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"jv_is_float\00" }>
@.vstr.161 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"jv_is_string\00" }>
@.vstr.162 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"jv_is_array\00" }>
@.vstr.163 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"jv_is_object\00" }>
@.vstr.164 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"jv_null\00" }>
@.vstr.165 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"jv_bool\00" }>
@.vstr.166 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"jv_int\00" }>
@.vstr.167 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"jv_float\00" }>
@.vstr.168 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"jv_string\00" }>
@.vstr.169 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"jv_array\00" }>
@.vstr.170 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"jv_object\00" }>
@.vstr.171 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"jv_container_id\00" }>
@.vstr.172 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"jv_as_bool\00" }>
@.vstr.173 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"jv_as_int\00" }>
@.vstr.174 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"jv_as_float\00" }>
@.vstr.175 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"jv_as_string\00" }>
@.vstr.176 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"jv_kind_name\00" }>
@.vstr.177 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"json_error_new\00" }>
@.vstr.178 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"json_error_kind_name\00" }>
@.vstr.179 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"json_error_format\00" }>
@.vstr.180 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"json_object_new\00" }>
@.vstr.181 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"json_object_set\00" }>
@.vstr.182 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"json_object_get_kind\00" }>
@.vstr.183 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"json_object_get_string\00" }>
@.vstr.184 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"json_object_get_int\00" }>
@.vstr.185 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"json_object_get_bool\00" }>
@.vstr.186 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"json_object_has\00" }>
@.vstr.187 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"json_object_len\00" }>
@.vstr.188 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"json_object_key_at\00" }>
@.vstr.189 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"json_array_new\00" }>
@.vstr.190 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"json_array_push\00" }>
@.vstr.191 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"json_array_len\00" }>
@.vstr.192 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"json_array_get_kind\00" }>
@.vstr.193 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"json_array_get_string\00" }>
@.vstr.194 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"json_array_get_int\00" }>
@.vstr.195 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"json_object_get_float\00" }>
@.vstr.196 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"json_array_get_bool\00" }>
@.vstr.197 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"json_array_get_float\00" }>
@.vstr.198 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"json_object_get_container_id\00" }>
@.vstr.199 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"json_array_get_container_id\00" }>
@.vstr.200 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"json_parse\00" }>

declare i64 @str_eq(i64, i64)

define internal i64 @__stdlib_str_eq(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @str_eq(i64 %a1, i64 %b2), !dbg !5
  %ne = icmp ne i64 %call, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  ret i64 %ne.i64, !dbg !5
}

define internal i64 @stdlib_declare_fn(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %ctx = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ctx, align 8, !dbg !5
  %name = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %name, align 8, !dbg !5
  %param_count = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %param_count, align 8, !dbg !5
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %module = load i64, ptr %field, align 8, !dbg !15
  %name2 = load i64, ptr %name, align 8, !dbg !15, !tbaa !6
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name2), !dbg !15
  %existing = alloca i64, align 8, !dbg !15
  store i64 %call, ptr %existing, align 8, !dbg !15
    #dbg_declare(ptr %existing, !12, !DIExpression(), !16)
  %ne = icmp ne i64 %call, 0, !dbg !15
  %ne.i64 = zext i1 %ne to i64, !dbg !15
  %cond = trunc i64 %ne.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i64 0, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %call4 = call i64 @codegen_target_ty_size(i64 %ctx3), !dbg !18
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !18
  %param_count7 = load i64, ptr %param_count, align 8, !dbg !18, !tbaa !6
  %call8 = call i64 @vela_make_fn_type_i64(i64 %call4, i64 %call6, i64 %param_count7, i64 0), !dbg !18
  %fn_ty = alloca i64, align 8, !dbg !18
  store i64 %call8, ptr %fn_ty, align 8, !dbg !18
    #dbg_declare(ptr %fn_ty, !14, !DIExpression(), !19)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !18
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !18
  %module12 = load i64, ptr %field11, align 8, !dbg !18
  %name13 = load i64, ptr %name, align 8, !dbg !18, !tbaa !6
  %call14 = call i64 @LLVMAddFunction(i64 %module12, i64 %name13, i64 %call8), !dbg !18
  ret i64 %call14, !dbg !18
}

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

define i64 @stdlib_declare_module(i64 %0, i64 %1) !dbg !20 {
entry:
  %ctx = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %ctx, align 8, !dbg !18
  %module_name = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %module_name, align 8, !dbg !18
  %module_name1 = load i64, ptr %module_name, align 8, !dbg !18, !tbaa !6
  %call = call i64 @__stdlib_str_eq(i64 %module_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !18
  %cond = trunc i64 %call to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %call3 = call i64 @stdlib_declare_math(i64 %ctx2), !dbg !18
  ret i64 1, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %module_name4 = load i64, ptr %module_name, align 8, !dbg !21, !tbaa !6
  %call5 = call i64 @__stdlib_str_eq(i64 %module_name4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !21
  %cond6 = trunc i64 %call5 to i1, !dbg !21
  br i1 %cond6, label %then7, label %else8, !dbg !21

then7:                                            ; preds = %merge
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !21, !tbaa !6
  %call11 = call i64 @stdlib_declare_collections(i64 %ctx10), !dbg !21
  ret i64 1, !dbg !22

else8:                                            ; preds = %merge
  br label %merge9, !dbg !22

merge9:                                           ; preds = %else8
  %module_name12 = load i64, ptr %module_name, align 8, !dbg !22, !tbaa !6
  %call13 = call i64 @__stdlib_str_eq(i64 %module_name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !22
  %cond14 = trunc i64 %call13 to i1, !dbg !22
  br i1 %cond14, label %then15, label %else16, !dbg !22

then15:                                           ; preds = %merge9
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !6
  %call19 = call i64 @stdlib_declare_io(i64 %ctx18), !dbg !22
  ret i64 1, !dbg !23

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !23

merge17:                                          ; preds = %else16
  %module_name20 = load i64, ptr %module_name, align 8, !dbg !23, !tbaa !6
  %call21 = call i64 @__stdlib_str_eq(i64 %module_name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !23
  %cond22 = trunc i64 %call21 to i1, !dbg !23
  br i1 %cond22, label %then23, label %else24, !dbg !23

then23:                                           ; preds = %merge17
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !23, !tbaa !6
  %call27 = call i64 @stdlib_declare_fs(i64 %ctx26), !dbg !23
  ret i64 1, !dbg !24

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !24

merge25:                                          ; preds = %else24
  %module_name28 = load i64, ptr %module_name, align 8, !dbg !24, !tbaa !6
  %call29 = call i64 @__stdlib_str_eq(i64 %module_name28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !24
  %cond30 = trunc i64 %call29 to i1, !dbg !24
  br i1 %cond30, label %then31, label %else32, !dbg !24

then31:                                           ; preds = %merge25
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !24, !tbaa !6
  %call35 = call i64 @stdlib_declare_hash(i64 %ctx34), !dbg !24
  ret i64 1, !dbg !25

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !25

merge33:                                          ; preds = %else32
  %module_name36 = load i64, ptr %module_name, align 8, !dbg !25, !tbaa !6
  %call37 = call i64 @__stdlib_str_eq(i64 %module_name36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !25
  %cond38 = trunc i64 %call37 to i1, !dbg !25
  br i1 %cond38, label %then39, label %else40, !dbg !25

then39:                                           ; preds = %merge33
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !25, !tbaa !6
  %call43 = call i64 @stdlib_declare_unicode(i64 %ctx42), !dbg !25
  ret i64 1, !dbg !26

else40:                                           ; preds = %merge33
  br label %merge41, !dbg !26

merge41:                                          ; preds = %else40
  %module_name44 = load i64, ptr %module_name, align 8, !dbg !26, !tbaa !6
  %call45 = call i64 @__stdlib_str_eq(i64 %module_name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !26
  %cond46 = trunc i64 %call45 to i1, !dbg !26
  br i1 %cond46, label %then47, label %else48, !dbg !26

then47:                                           ; preds = %merge41
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !26, !tbaa !6
  %call51 = call i64 @stdlib_declare_time(i64 %ctx50), !dbg !26
  ret i64 1, !dbg !27

else48:                                           ; preds = %merge41
  br label %merge49, !dbg !27

merge49:                                          ; preds = %else48
  %module_name52 = load i64, ptr %module_name, align 8, !dbg !27, !tbaa !6
  %call53 = call i64 @__stdlib_str_eq(i64 %module_name52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !27
  %cond54 = trunc i64 %call53 to i1, !dbg !27
  br i1 %cond54, label %then55, label %else56, !dbg !27

then55:                                           ; preds = %merge49
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !27, !tbaa !6
  %call59 = call i64 @stdlib_declare_json(i64 %ctx58), !dbg !27
  ret i64 1, !dbg !28

else56:                                           ; preds = %merge49
  br label %merge57, !dbg !28

merge57:                                          ; preds = %else56
  %module_name60 = load i64, ptr %module_name, align 8, !dbg !28, !tbaa !6
  %call61 = call i64 @__stdlib_str_eq(i64 %module_name60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !28
  %cond62 = trunc i64 %call61 to i1, !dbg !28
  br i1 %cond62, label %then63, label %else64, !dbg !28

then63:                                           ; preds = %merge57
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !28, !tbaa !6
  %call67 = call i64 @stdlib_declare_json_error(i64 %ctx66), !dbg !28
  ret i64 1, !dbg !29

else64:                                           ; preds = %merge57
  br label %merge65, !dbg !29

merge65:                                          ; preds = %else64
  %module_name68 = load i64, ptr %module_name, align 8, !dbg !29, !tbaa !6
  %call69 = call i64 @__stdlib_str_eq(i64 %module_name68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !29
  %cond70 = trunc i64 %call69 to i1, !dbg !29
  br i1 %cond70, label %then71, label %else72, !dbg !29

then71:                                           ; preds = %merge65
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !29, !tbaa !6
  %call75 = call i64 @stdlib_declare_json_object(i64 %ctx74), !dbg !29
  ret i64 1, !dbg !30

else72:                                           ; preds = %merge65
  br label %merge73, !dbg !30

merge73:                                          ; preds = %else72
  %module_name76 = load i64, ptr %module_name, align 8, !dbg !30, !tbaa !6
  %call77 = call i64 @__stdlib_str_eq(i64 %module_name76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !30
  %cond78 = trunc i64 %call77 to i1, !dbg !30
  br i1 %cond78, label %then79, label %else80, !dbg !30

then79:                                           ; preds = %merge73
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !6
  %call83 = call i64 @stdlib_declare_json_naive(i64 %ctx82), !dbg !30
  ret i64 1, !dbg !31

else80:                                           ; preds = %merge73
  br label %merge81, !dbg !31

merge81:                                          ; preds = %else80
  ret i64 0, !dbg !32
}

define internal i64 @stdlib_declare_math(i64 %0) !dbg !33 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @stdlib_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call3 = call i64 @stdlib_declare_fn(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call5 = call i64 @stdlib_declare_fn(i64 %ctx4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call7 = call i64 @stdlib_declare_fn(i64 %ctx6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 3), !dbg !34
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call9 = call i64 @stdlib_declare_fn(i64 %ctx8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call11 = call i64 @stdlib_declare_fn(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call13 = call i64 @stdlib_declare_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call15 = call i64 @stdlib_declare_fn(i64 %ctx14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call17 = call i64 @stdlib_declare_fn(i64 %ctx16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call19 = call i64 @stdlib_declare_fn(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call21 = call i64 @stdlib_declare_fn(i64 %ctx20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call23 = call i64 @stdlib_declare_fn(i64 %ctx22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call25 = call i64 @stdlib_declare_fn(i64 %ctx24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call27 = call i64 @stdlib_declare_fn(i64 %ctx26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call29 = call i64 @stdlib_declare_fn(i64 %ctx28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call31 = call i64 @stdlib_declare_fn(i64 %ctx30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call33 = call i64 @stdlib_declare_fn(i64 %ctx32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 3), !dbg !34
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call35 = call i64 @stdlib_declare_fn(i64 %ctx34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call37 = call i64 @stdlib_declare_fn(i64 %ctx36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call39 = call i64 @stdlib_declare_fn(i64 %ctx38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call41 = call i64 @stdlib_declare_fn(i64 %ctx40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call43 = call i64 @stdlib_declare_fn(i64 %ctx42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 2), !dbg !34
  ret i64 %call43, !dbg !34
}

define internal i64 @stdlib_declare_collections(i64 %0) !dbg !36 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @stdlib_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call3 = call i64 @stdlib_declare_fn(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 0), !dbg !34
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call5 = call i64 @stdlib_declare_fn(i64 %ctx4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 0), !dbg !34
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call7 = call i64 @stdlib_declare_fn(i64 %ctx6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call9 = call i64 @stdlib_declare_fn(i64 %ctx8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call11 = call i64 @stdlib_declare_fn(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call13 = call i64 @stdlib_declare_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call15 = call i64 @stdlib_declare_fn(i64 %ctx14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 0), !dbg !34
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call17 = call i64 @stdlib_declare_fn(i64 %ctx16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 3), !dbg !34
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call19 = call i64 @stdlib_declare_fn(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call21 = call i64 @stdlib_declare_fn(i64 %ctx20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call23 = call i64 @stdlib_declare_fn(i64 %ctx22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call25 = call i64 @stdlib_declare_fn(i64 %ctx24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call27 = call i64 @stdlib_declare_fn(i64 %ctx26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call29 = call i64 @stdlib_declare_fn(i64 %ctx28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call31 = call i64 @stdlib_declare_fn(i64 %ctx30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call33 = call i64 @stdlib_declare_fn(i64 %ctx32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call35 = call i64 @stdlib_declare_fn(i64 %ctx34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 0), !dbg !34
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call37 = call i64 @stdlib_declare_fn(i64 %ctx36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 1), !dbg !34
  ret i64 %call37, !dbg !34
}

define internal i64 @stdlib_declare_io(i64 %0) !dbg !37 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @stdlib_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 0), !dbg !34
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call3 = call i64 @stdlib_declare_fn(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call5 = call i64 @stdlib_declare_fn(i64 %ctx4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call7 = call i64 @stdlib_declare_fn(i64 %ctx6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call9 = call i64 @stdlib_declare_fn(i64 %ctx8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call11 = call i64 @stdlib_declare_fn(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call13 = call i64 @stdlib_declare_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call15 = call i64 @stdlib_declare_fn(i64 %ctx14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call17 = call i64 @stdlib_declare_fn(i64 %ctx16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call19 = call i64 @stdlib_declare_fn(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call21 = call i64 @stdlib_declare_fn(i64 %ctx20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call23 = call i64 @stdlib_declare_fn(i64 %ctx22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call25 = call i64 @stdlib_declare_fn(i64 %ctx24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call27 = call i64 @stdlib_declare_fn(i64 %ctx26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call29 = call i64 @stdlib_declare_fn(i64 %ctx28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call31 = call i64 @stdlib_declare_fn(i64 %ctx30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call33 = call i64 @stdlib_declare_fn(i64 %ctx32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), i64 0), !dbg !34
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call35 = call i64 @stdlib_declare_fn(i64 %ctx34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call37 = call i64 @stdlib_declare_fn(i64 %ctx36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call39 = call i64 @stdlib_declare_fn(i64 %ctx38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call41 = call i64 @stdlib_declare_fn(i64 %ctx40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call43 = call i64 @stdlib_declare_fn(i64 %ctx42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call45 = call i64 @stdlib_declare_fn(i64 %ctx44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call47 = call i64 @stdlib_declare_fn(i64 %ctx46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call49 = call i64 @stdlib_declare_fn(i64 %ctx48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), i64 1), !dbg !34
  ret i64 %call49, !dbg !34
}

define internal i64 @stdlib_declare_fs(i64 %0) !dbg !38 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @stdlib_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call3 = call i64 @stdlib_declare_fn(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call5 = call i64 @stdlib_declare_fn(i64 %ctx4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call7 = call i64 @stdlib_declare_fn(i64 %ctx6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call9 = call i64 @stdlib_declare_fn(i64 %ctx8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call11 = call i64 @stdlib_declare_fn(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call13 = call i64 @stdlib_declare_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call15 = call i64 @stdlib_declare_fn(i64 %ctx14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call17 = call i64 @stdlib_declare_fn(i64 %ctx16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call19 = call i64 @stdlib_declare_fn(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call21 = call i64 @stdlib_declare_fn(i64 %ctx20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call23 = call i64 @stdlib_declare_fn(i64 %ctx22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call25 = call i64 @stdlib_declare_fn(i64 %ctx24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call27 = call i64 @stdlib_declare_fn(i64 %ctx26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call29 = call i64 @stdlib_declare_fn(i64 %ctx28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call31 = call i64 @stdlib_declare_fn(i64 %ctx30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call33 = call i64 @stdlib_declare_fn(i64 %ctx32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), i64 1), !dbg !34
  ret i64 %call33, !dbg !34
}

define internal i64 @stdlib_declare_hash(i64 %0) !dbg !39 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @stdlib_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call3 = call i64 @stdlib_declare_fn(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call5 = call i64 @stdlib_declare_fn(i64 %ctx4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call7 = call i64 @stdlib_declare_fn(i64 %ctx6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call9 = call i64 @stdlib_declare_fn(i64 %ctx8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call11 = call i64 @stdlib_declare_fn(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call13 = call i64 @stdlib_declare_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call15 = call i64 @stdlib_declare_fn(i64 %ctx14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call17 = call i64 @stdlib_declare_fn(i64 %ctx16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call19 = call i64 @stdlib_declare_fn(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64), i64 0), !dbg !34
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call21 = call i64 @stdlib_declare_fn(i64 %ctx20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call23 = call i64 @stdlib_declare_fn(i64 %ctx22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call25 = call i64 @stdlib_declare_fn(i64 %ctx24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call27 = call i64 @stdlib_declare_fn(i64 %ctx26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call29 = call i64 @stdlib_declare_fn(i64 %ctx28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64), i64 0), !dbg !34
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call31 = call i64 @stdlib_declare_fn(i64 %ctx30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64), i64 1), !dbg !34
  ret i64 %call31, !dbg !34
}

define internal i64 @stdlib_declare_unicode(i64 %0) !dbg !40 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @stdlib_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call3 = call i64 @stdlib_declare_fn(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call5 = call i64 @stdlib_declare_fn(i64 %ctx4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call7 = call i64 @stdlib_declare_fn(i64 %ctx6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call9 = call i64 @stdlib_declare_fn(i64 %ctx8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call11 = call i64 @stdlib_declare_fn(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call13 = call i64 @stdlib_declare_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call15 = call i64 @stdlib_declare_fn(i64 %ctx14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call17 = call i64 @stdlib_declare_fn(i64 %ctx16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call19 = call i64 @stdlib_declare_fn(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call21 = call i64 @stdlib_declare_fn(i64 %ctx20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call23 = call i64 @stdlib_declare_fn(i64 %ctx22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call25 = call i64 @stdlib_declare_fn(i64 %ctx24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call27 = call i64 @stdlib_declare_fn(i64 %ctx26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call29 = call i64 @stdlib_declare_fn(i64 %ctx28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call31 = call i64 @stdlib_declare_fn(i64 %ctx30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call33 = call i64 @stdlib_declare_fn(i64 %ctx32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call35 = call i64 @stdlib_declare_fn(i64 %ctx34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call37 = call i64 @stdlib_declare_fn(i64 %ctx36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call39 = call i64 @stdlib_declare_fn(i64 %ctx38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call41 = call i64 @stdlib_declare_fn(i64 %ctx40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call43 = call i64 @stdlib_declare_fn(i64 %ctx42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64), i64 2), !dbg !34
  ret i64 %call43, !dbg !34
}

define internal i64 @stdlib_declare_time(i64 %0) !dbg !41 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @stdlib_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call3 = call i64 @stdlib_declare_fn(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call5 = call i64 @stdlib_declare_fn(i64 %ctx4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call7 = call i64 @stdlib_declare_fn(i64 %ctx6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call9 = call i64 @stdlib_declare_fn(i64 %ctx8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call11 = call i64 @stdlib_declare_fn(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call13 = call i64 @stdlib_declare_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call15 = call i64 @stdlib_declare_fn(i64 %ctx14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call17 = call i64 @stdlib_declare_fn(i64 %ctx16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call19 = call i64 @stdlib_declare_fn(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call21 = call i64 @stdlib_declare_fn(i64 %ctx20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call23 = call i64 @stdlib_declare_fn(i64 %ctx22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call25 = call i64 @stdlib_declare_fn(i64 %ctx24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64), i64 1), !dbg !34
  ret i64 %call25, !dbg !34
}

define internal i64 @stdlib_declare_json(i64 %0) !dbg !42 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @stdlib_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call3 = call i64 @stdlib_declare_fn(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call5 = call i64 @stdlib_declare_fn(i64 %ctx4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call7 = call i64 @stdlib_declare_fn(i64 %ctx6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call9 = call i64 @stdlib_declare_fn(i64 %ctx8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.160, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call11 = call i64 @stdlib_declare_fn(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.161, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call13 = call i64 @stdlib_declare_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.162, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call15 = call i64 @stdlib_declare_fn(i64 %ctx14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.163, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call17 = call i64 @stdlib_declare_fn(i64 %ctx16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.164, i32 0, i32 1) to i64), i64 0), !dbg !34
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call19 = call i64 @stdlib_declare_fn(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.165, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call21 = call i64 @stdlib_declare_fn(i64 %ctx20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.166, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call23 = call i64 @stdlib_declare_fn(i64 %ctx22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.167, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call25 = call i64 @stdlib_declare_fn(i64 %ctx24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.168, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call27 = call i64 @stdlib_declare_fn(i64 %ctx26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.169, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call29 = call i64 @stdlib_declare_fn(i64 %ctx28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.170, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call31 = call i64 @stdlib_declare_fn(i64 %ctx30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.171, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call33 = call i64 @stdlib_declare_fn(i64 %ctx32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.172, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call35 = call i64 @stdlib_declare_fn(i64 %ctx34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.173, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call37 = call i64 @stdlib_declare_fn(i64 %ctx36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.174, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call39 = call i64 @stdlib_declare_fn(i64 %ctx38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.175, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call41 = call i64 @stdlib_declare_fn(i64 %ctx40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.176, i32 0, i32 1) to i64), i64 1), !dbg !34
  ret i64 %call41, !dbg !34
}

define internal i64 @stdlib_declare_json_error(i64 %0) !dbg !43 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @stdlib_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.177, i32 0, i32 1) to i64), i64 4), !dbg !34
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call3 = call i64 @stdlib_declare_fn(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.178, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call5 = call i64 @stdlib_declare_fn(i64 %ctx4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.179, i32 0, i32 1) to i64), i64 1), !dbg !34
  ret i64 %call5, !dbg !34
}

define internal i64 @stdlib_declare_json_object(i64 %0) !dbg !44 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @stdlib_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.180, i32 0, i32 1) to i64), i64 0), !dbg !34
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call3 = call i64 @stdlib_declare_fn(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.181, i32 0, i32 1) to i64), i64 3), !dbg !34
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call5 = call i64 @stdlib_declare_fn(i64 %ctx4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.182, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call7 = call i64 @stdlib_declare_fn(i64 %ctx6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.183, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call9 = call i64 @stdlib_declare_fn(i64 %ctx8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.184, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call11 = call i64 @stdlib_declare_fn(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.185, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call13 = call i64 @stdlib_declare_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.186, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call15 = call i64 @stdlib_declare_fn(i64 %ctx14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.187, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call17 = call i64 @stdlib_declare_fn(i64 %ctx16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.188, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call19 = call i64 @stdlib_declare_fn(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.189, i32 0, i32 1) to i64), i64 0), !dbg !34
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call21 = call i64 @stdlib_declare_fn(i64 %ctx20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.190, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call23 = call i64 @stdlib_declare_fn(i64 %ctx22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.191, i32 0, i32 1) to i64), i64 1), !dbg !34
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call25 = call i64 @stdlib_declare_fn(i64 %ctx24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.192, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call27 = call i64 @stdlib_declare_fn(i64 %ctx26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.193, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call29 = call i64 @stdlib_declare_fn(i64 %ctx28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.194, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call31 = call i64 @stdlib_declare_fn(i64 %ctx30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.195, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call33 = call i64 @stdlib_declare_fn(i64 %ctx32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.196, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call35 = call i64 @stdlib_declare_fn(i64 %ctx34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.197, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call37 = call i64 @stdlib_declare_fn(i64 %ctx36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.198, i32 0, i32 1) to i64), i64 2), !dbg !34
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call39 = call i64 @stdlib_declare_fn(i64 %ctx38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.199, i32 0, i32 1) to i64), i64 2), !dbg !34
  ret i64 %call39, !dbg !34
}

define internal i64 @stdlib_declare_json_naive(i64 %0) !dbg !45 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @stdlib_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.200, i32 0, i32 1) to i64), i64 1), !dbg !34
  ret i64 %call, !dbg !34
}

define i64 @stdlib_is_known_module(i64 %0) !dbg !35 {
entry:
  %name = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %name, align 8, !dbg !32
  %name1 = load i64, ptr %name, align 8, !dbg !32, !tbaa !6
  %call = call i64 @__stdlib_str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !32
  %cond = trunc i64 %call to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  ret i64 1, !dbg !46

else:                                             ; preds = %entry
  br label %merge, !dbg !46

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !46, !tbaa !6
  %call3 = call i64 @__stdlib_str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !46
  %cond4 = trunc i64 %call3 to i1, !dbg !46
  br i1 %cond4, label %then5, label %else6, !dbg !46

then5:                                            ; preds = %merge
  ret i64 1, !dbg !47

else6:                                            ; preds = %merge
  br label %merge7, !dbg !47

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !47, !tbaa !6
  %call9 = call i64 @__stdlib_str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !47
  %cond10 = trunc i64 %call9 to i1, !dbg !47
  br i1 %cond10, label %then11, label %else12, !dbg !47

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !48

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !48

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !48, !tbaa !6
  %call15 = call i64 @__stdlib_str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !48
  %cond16 = trunc i64 %call15 to i1, !dbg !48
  br i1 %cond16, label %then17, label %else18, !dbg !48

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !49

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !49

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !49, !tbaa !6
  %call21 = call i64 @__stdlib_str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !49
  %cond22 = trunc i64 %call21 to i1, !dbg !49
  br i1 %cond22, label %then23, label %else24, !dbg !49

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !50

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !50

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !50, !tbaa !6
  %call27 = call i64 @__stdlib_str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !50
  %cond28 = trunc i64 %call27 to i1, !dbg !50
  br i1 %cond28, label %then29, label %else30, !dbg !50

then29:                                           ; preds = %merge25
  ret i64 1, !dbg !51

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !51

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !51, !tbaa !6
  %call33 = call i64 @__stdlib_str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !51
  %cond34 = trunc i64 %call33 to i1, !dbg !51
  br i1 %cond34, label %then35, label %else36, !dbg !51

then35:                                           ; preds = %merge31
  ret i64 1, !dbg !52

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !52

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !52, !tbaa !6
  %call39 = call i64 @__stdlib_str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !52
  %cond40 = trunc i64 %call39 to i1, !dbg !52
  br i1 %cond40, label %then41, label %else42, !dbg !52

then41:                                           ; preds = %merge37
  ret i64 1, !dbg !53

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !53

merge43:                                          ; preds = %else42
  %name44 = load i64, ptr %name, align 8, !dbg !53, !tbaa !6
  %call45 = call i64 @__stdlib_str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !53
  %cond46 = trunc i64 %call45 to i1, !dbg !53
  br i1 %cond46, label %then47, label %else48, !dbg !53

then47:                                           ; preds = %merge43
  ret i64 1, !dbg !54

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !54

merge49:                                          ; preds = %else48
  %name50 = load i64, ptr %name, align 8, !dbg !54, !tbaa !6
  %call51 = call i64 @__stdlib_str_eq(i64 %name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !54
  %cond52 = trunc i64 %call51 to i1, !dbg !54
  br i1 %cond52, label %then53, label %else54, !dbg !54

then53:                                           ; preds = %merge49
  ret i64 1, !dbg !55

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !55

merge55:                                          ; preds = %else54
  %name56 = load i64, ptr %name, align 8, !dbg !55, !tbaa !6
  %call57 = call i64 @__stdlib_str_eq(i64 %name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !55
  %cond58 = trunc i64 %call57 to i1, !dbg !55
  br i1 %cond58, label %then59, label %else60, !dbg !55

then59:                                           ; preds = %merge55
  ret i64 1, !dbg !56

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !56

merge61:                                          ; preds = %else60
  ret i64 0, !dbg !34
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/stdlib_registry.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__stdlib_str_eq", linkageName: "__stdlib_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 12, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "stdlib_declare_fn", linkageName: "stdlib_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14}
!12 = !DILocalVariable(name: "existing", scope: !10, file: !1, line: 17, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "fn_ty", scope: !10, file: !1, line: 19, type: !13)
!15 = !DILocation(line: 17, column: 5, scope: !10)
!16 = !DILocation(line: 17, scope: !10)
!17 = !DILocation(line: 18, column: 24, scope: !10)
!18 = !DILocation(line: 19, column: 5, scope: !10)
!19 = !DILocation(line: 19, scope: !10)
!20 = distinct !DISubprogram(name: "stdlib_declare_module", linkageName: "stdlib_declare_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 31, column: 9, scope: !20)
!22 = !DILocation(line: 35, column: 9, scope: !20)
!23 = !DILocation(line: 39, column: 9, scope: !20)
!24 = !DILocation(line: 43, column: 9, scope: !20)
!25 = !DILocation(line: 47, column: 9, scope: !20)
!26 = !DILocation(line: 51, column: 9, scope: !20)
!27 = !DILocation(line: 55, column: 9, scope: !20)
!28 = !DILocation(line: 59, column: 9, scope: !20)
!29 = !DILocation(line: 63, column: 9, scope: !20)
!30 = !DILocation(line: 67, column: 9, scope: !20)
!31 = !DILocation(line: 71, column: 9, scope: !20)
!32 = !DILocation(line: 73, column: 5, scope: !20)
!33 = distinct !DISubprogram(name: "stdlib_declare_math", linkageName: "stdlib_declare_math", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 89, column: 5, scope: !35)
!35 = distinct !DISubprogram(name: "stdlib_is_known_module", linkageName: "stdlib_is_known_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = distinct !DISubprogram(name: "stdlib_declare_collections", linkageName: "stdlib_declare_collections", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = distinct !DISubprogram(name: "stdlib_declare_io", linkageName: "stdlib_declare_io", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = distinct !DISubprogram(name: "stdlib_declare_fs", linkageName: "stdlib_declare_fs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = distinct !DISubprogram(name: "stdlib_declare_hash", linkageName: "stdlib_declare_hash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = distinct !DISubprogram(name: "stdlib_declare_unicode", linkageName: "stdlib_declare_unicode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = distinct !DISubprogram(name: "stdlib_declare_time", linkageName: "stdlib_declare_time", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = distinct !DISubprogram(name: "stdlib_declare_json", linkageName: "stdlib_declare_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = distinct !DISubprogram(name: "stdlib_declare_json_error", linkageName: "stdlib_declare_json_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = distinct !DISubprogram(name: "stdlib_declare_json_object", linkageName: "stdlib_declare_json_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = distinct !DISubprogram(name: "stdlib_declare_json_naive", linkageName: "stdlib_declare_json_naive", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 78, column: 40, scope: !35)
!47 = !DILocation(line: 79, column: 47, scope: !35)
!48 = !DILocation(line: 80, column: 38, scope: !35)
!49 = !DILocation(line: 81, column: 38, scope: !35)
!50 = !DILocation(line: 82, column: 40, scope: !35)
!51 = !DILocation(line: 83, column: 43, scope: !35)
!52 = !DILocation(line: 84, column: 40, scope: !35)
!53 = !DILocation(line: 85, column: 40, scope: !35)
!54 = !DILocation(line: 86, column: 46, scope: !35)
!55 = !DILocation(line: 87, column: 47, scope: !35)
!56 = !DILocation(line: 88, column: 46, scope: !35)
