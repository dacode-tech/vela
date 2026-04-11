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

declare i64 @str_eq(ptr, ptr)

define internal i1 @__stdlib_str_eq(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call = call i64 @str_eq(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %ne = icmp ne i64 %call, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !5
  ret i1 %r.i1, !dbg !5
}

define internal void @stdlib_declare_fn(ptr %0, ptr %1, i64 %2) !dbg !6 {
entry:
  %ctx = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %ctx, align 8, !dbg !5
  %name = alloca ptr, align 8, !dbg !5
  store ptr %1, ptr %name, align 8, !dbg !5
  %param_count = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %param_count, align 8, !dbg !5
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !11
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !11
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !11
  %name2 = load ptr, ptr %name, align 8, !dbg !11
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !11
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !11
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !11
  %existing = alloca i64, align 8, !dbg !11
  store i64 %call, ptr %existing, align 8, !dbg !11
    #dbg_declare(ptr %existing, !8, !DIExpression(), !12)
  %ne = icmp ne i64 %call, 0, !dbg !11
  %ne.i64 = zext i1 %ne to i64, !dbg !11
  %cond = trunc i64 %ne.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  ret void, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !14
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !14
  %fget5 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr4), !dbg !14
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !14
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !14
  %fget8 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr7), !dbg !14
  %param_count9 = load i64, ptr %param_count, align 8, !dbg !14
  %call10 = call i64 @vela_make_fn_type_i64(i64 %fget5, i64 %fget8, i64 %param_count9, i64 0), !dbg !14
  %fn_ty = alloca i64, align 8, !dbg !14
  store i64 %call10, ptr %fn_ty, align 8, !dbg !14
    #dbg_declare(ptr %fn_ty, !10, !DIExpression(), !15)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !14
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !14
  %fget13 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr12), !dbg !14
  %name14 = load ptr, ptr %name, align 8, !dbg !14
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !14
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !14
  %call17 = call i64 @LLVMAddFunction(i64 %fget13, ptr %a.ptr16, i64 %call10), !dbg !14
  ret void, !dbg !14
}

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @LLVMAddFunction(i64, ptr, i64)

define i1 @stdlib_declare_module(ptr %0, ptr %1) !dbg !16 {
entry:
  %ctx = alloca ptr, align 8, !dbg !14
  store ptr %0, ptr %ctx, align 8, !dbg !14
  %module_name = alloca ptr, align 8, !dbg !14
  store ptr %1, ptr %module_name, align 8, !dbg !14
  %module_name1 = load ptr, ptr %module_name, align 8, !dbg !14
  %v.i64 = ptrtoint ptr %module_name1 to i64, !dbg !14
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !14
  %call = call i1 @__stdlib_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !14
  %p.i64 = zext i1 %call to i64, !dbg !14
  %cond = trunc i64 %p.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !14
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !14
  call void @stdlib_declare_math(ptr %a.ptr3), !dbg !14
  ret i1 true, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %module_name4 = load ptr, ptr %module_name, align 8, !dbg !17
  %v.i645 = ptrtoint ptr %module_name4 to i64, !dbg !17
  %a.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !17
  %call7 = call i1 @__stdlib_str_eq(ptr %a.ptr6, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !17
  %p.i648 = zext i1 %call7 to i64, !dbg !17
  %cond9 = trunc i64 %p.i648 to i1, !dbg !17
  br i1 %cond9, label %then10, label %else11, !dbg !17

then10:                                           ; preds = %merge
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !17
  %a.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !17
  call void @stdlib_declare_collections(ptr %a.ptr14), !dbg !17
  ret i1 true, !dbg !18

else11:                                           ; preds = %merge
  br label %merge12, !dbg !18

merge12:                                          ; preds = %else11
  %module_name15 = load ptr, ptr %module_name, align 8, !dbg !18
  %v.i6416 = ptrtoint ptr %module_name15 to i64, !dbg !18
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !18
  %call18 = call i1 @__stdlib_str_eq(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !18
  %p.i6419 = zext i1 %call18 to i64, !dbg !18
  %cond20 = trunc i64 %p.i6419 to i1, !dbg !18
  br i1 %cond20, label %then21, label %else22, !dbg !18

then21:                                           ; preds = %merge12
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !18
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !18
  call void @stdlib_declare_io(ptr %a.ptr25), !dbg !18
  ret i1 true, !dbg !19

else22:                                           ; preds = %merge12
  br label %merge23, !dbg !19

merge23:                                          ; preds = %else22
  %module_name26 = load ptr, ptr %module_name, align 8, !dbg !19
  %v.i6427 = ptrtoint ptr %module_name26 to i64, !dbg !19
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !19
  %call29 = call i1 @__stdlib_str_eq(ptr %a.ptr28, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !19
  %p.i6430 = zext i1 %call29 to i64, !dbg !19
  %cond31 = trunc i64 %p.i6430 to i1, !dbg !19
  br i1 %cond31, label %then32, label %else33, !dbg !19

then32:                                           ; preds = %merge23
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !19
  %a.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !19
  call void @stdlib_declare_fs(ptr %a.ptr36), !dbg !19
  ret i1 true, !dbg !20

else33:                                           ; preds = %merge23
  br label %merge34, !dbg !20

merge34:                                          ; preds = %else33
  %module_name37 = load ptr, ptr %module_name, align 8, !dbg !20
  %v.i6438 = ptrtoint ptr %module_name37 to i64, !dbg !20
  %a.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !20
  %call40 = call i1 @__stdlib_str_eq(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !20
  %p.i6441 = zext i1 %call40 to i64, !dbg !20
  %cond42 = trunc i64 %p.i6441 to i1, !dbg !20
  br i1 %cond42, label %then43, label %else44, !dbg !20

then43:                                           ; preds = %merge34
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !20
  %a.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !20
  call void @stdlib_declare_hash(ptr %a.ptr47), !dbg !20
  ret i1 true, !dbg !21

else44:                                           ; preds = %merge34
  br label %merge45, !dbg !21

merge45:                                          ; preds = %else44
  %module_name48 = load ptr, ptr %module_name, align 8, !dbg !21
  %v.i6449 = ptrtoint ptr %module_name48 to i64, !dbg !21
  %a.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !21
  %call51 = call i1 @__stdlib_str_eq(ptr %a.ptr50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !21
  %p.i6452 = zext i1 %call51 to i64, !dbg !21
  %cond53 = trunc i64 %p.i6452 to i1, !dbg !21
  br i1 %cond53, label %then54, label %else55, !dbg !21

then54:                                           ; preds = %merge45
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !21
  %a.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !21
  call void @stdlib_declare_unicode(ptr %a.ptr58), !dbg !21
  ret i1 true, !dbg !22

else55:                                           ; preds = %merge45
  br label %merge56, !dbg !22

merge56:                                          ; preds = %else55
  %module_name59 = load ptr, ptr %module_name, align 8, !dbg !22
  %v.i6460 = ptrtoint ptr %module_name59 to i64, !dbg !22
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !22
  %call62 = call i1 @__stdlib_str_eq(ptr %a.ptr61, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !22
  %p.i6463 = zext i1 %call62 to i64, !dbg !22
  %cond64 = trunc i64 %p.i6463 to i1, !dbg !22
  br i1 %cond64, label %then65, label %else66, !dbg !22

then65:                                           ; preds = %merge56
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !22
  %a.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !22
  call void @stdlib_declare_time(ptr %a.ptr69), !dbg !22
  ret i1 true, !dbg !23

else66:                                           ; preds = %merge56
  br label %merge67, !dbg !23

merge67:                                          ; preds = %else66
  %module_name70 = load ptr, ptr %module_name, align 8, !dbg !23
  %v.i6471 = ptrtoint ptr %module_name70 to i64, !dbg !23
  %a.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !23
  %call73 = call i1 @__stdlib_str_eq(ptr %a.ptr72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !23
  %p.i6474 = zext i1 %call73 to i64, !dbg !23
  %cond75 = trunc i64 %p.i6474 to i1, !dbg !23
  br i1 %cond75, label %then76, label %else77, !dbg !23

then76:                                           ; preds = %merge67
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !23
  %a.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !23
  call void @stdlib_declare_json(ptr %a.ptr80), !dbg !23
  ret i1 true, !dbg !24

else77:                                           ; preds = %merge67
  br label %merge78, !dbg !24

merge78:                                          ; preds = %else77
  %module_name81 = load ptr, ptr %module_name, align 8, !dbg !24
  %v.i6482 = ptrtoint ptr %module_name81 to i64, !dbg !24
  %a.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !24
  %call84 = call i1 @__stdlib_str_eq(ptr %a.ptr83, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !24
  %p.i6485 = zext i1 %call84 to i64, !dbg !24
  %cond86 = trunc i64 %p.i6485 to i1, !dbg !24
  br i1 %cond86, label %then87, label %else88, !dbg !24

then87:                                           ; preds = %merge78
  %ctx90 = load i64, ptr %ctx, align 8, !dbg !24
  %a.ptr91 = inttoptr i64 %ctx90 to ptr, !dbg !24
  call void @stdlib_declare_json_error(ptr %a.ptr91), !dbg !24
  ret i1 true, !dbg !25

else88:                                           ; preds = %merge78
  br label %merge89, !dbg !25

merge89:                                          ; preds = %else88
  %module_name92 = load ptr, ptr %module_name, align 8, !dbg !25
  %v.i6493 = ptrtoint ptr %module_name92 to i64, !dbg !25
  %a.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !25
  %call95 = call i1 @__stdlib_str_eq(ptr %a.ptr94, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %p.i6496 = zext i1 %call95 to i64, !dbg !25
  %cond97 = trunc i64 %p.i6496 to i1, !dbg !25
  br i1 %cond97, label %then98, label %else99, !dbg !25

then98:                                           ; preds = %merge89
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !25
  %a.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !25
  call void @stdlib_declare_json_object(ptr %a.ptr102), !dbg !25
  ret i1 true, !dbg !26

else99:                                           ; preds = %merge89
  br label %merge100, !dbg !26

merge100:                                         ; preds = %else99
  %module_name103 = load ptr, ptr %module_name, align 8, !dbg !26
  %v.i64104 = ptrtoint ptr %module_name103 to i64, !dbg !26
  %a.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !26
  %call106 = call i1 @__stdlib_str_eq(ptr %a.ptr105, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !26
  %p.i64107 = zext i1 %call106 to i64, !dbg !26
  %cond108 = trunc i64 %p.i64107 to i1, !dbg !26
  br i1 %cond108, label %then109, label %else110, !dbg !26

then109:                                          ; preds = %merge100
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !26
  %a.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !26
  call void @stdlib_declare_json_naive(ptr %a.ptr113), !dbg !26
  ret i1 true, !dbg !27

else110:                                          ; preds = %merge100
  br label %merge111, !dbg !27

merge111:                                         ; preds = %else110
  ret i1 false, !dbg !28
}

define internal void @stdlib_declare_math(ptr %0) !dbg !29 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), i64 3), !dbg !30
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), i64 3), !dbg !30
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr35, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  ret void, !dbg !30
}

define internal void @stdlib_declare_collections(ptr %0) !dbg !32 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !30
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !30
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !30
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), i64 3), !dbg !30
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr35, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !30
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  ret void, !dbg !30
}

define internal void @stdlib_declare_io(ptr %0) !dbg !33 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !30
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !30
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr35, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr47, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  ret void, !dbg !30
}

define internal void @stdlib_declare_fs(ptr %0) !dbg !34 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  ret void, !dbg !30
}

define internal void @stdlib_declare_hash(ptr %0) !dbg !35 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !30
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !30
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  ret void, !dbg !30
}

define internal void @stdlib_declare_unicode(ptr %0) !dbg !36 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr35, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  ret void, !dbg !30
}

define internal void @stdlib_declare_time(ptr %0) !dbg !37 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  ret void, !dbg !30
}

define internal void @stdlib_declare_json(ptr %0) !dbg !38 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.160, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.161, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.162, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.163, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.164, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !30
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.165, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.166, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.167, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.168, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.169, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.170, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.171, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.172, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr35, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.173, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.174, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.175, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.176, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  ret void, !dbg !30
}

define internal void @stdlib_declare_json_error(ptr %0) !dbg !39 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.177, i32 0, i32 1) to i64) to ptr), i64 4), !dbg !30
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.178, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.179, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  ret void, !dbg !30
}

define internal void @stdlib_declare_json_object(ptr %0) !dbg !40 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.180, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !30
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.181, i32 0, i32 1) to i64) to ptr), i64 3), !dbg !30
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.182, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.183, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.184, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.185, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.186, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.187, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.188, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.189, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !30
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.190, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.191, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.192, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.193, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.194, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.195, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.196, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr35, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.197, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.198, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.199, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !30
  ret void, !dbg !30
}

define internal void @stdlib_declare_json_naive(ptr %0) !dbg !41 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  call void @stdlib_declare_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.200, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !30
  ret void, !dbg !30
}

define i1 @stdlib_is_known_module(ptr %0) !dbg !31 {
entry:
  %name = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %name, align 8, !dbg !28
  %name1 = load ptr, ptr %name, align 8, !dbg !28
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !28
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !28
  %call = call i1 @__stdlib_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !28
  %p.i64 = zext i1 %call to i64, !dbg !28
  %cond = trunc i64 %p.i64 to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  ret i1 true, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !42
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !42
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !42
  %call5 = call i1 @__stdlib_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !42
  %p.i646 = zext i1 %call5 to i64, !dbg !42
  %cond7 = trunc i64 %p.i646 to i1, !dbg !42
  br i1 %cond7, label %then8, label %else9, !dbg !42

then8:                                            ; preds = %merge
  ret i1 true, !dbg !43

else9:                                            ; preds = %merge
  br label %merge10, !dbg !43

merge10:                                          ; preds = %else9
  %name11 = load ptr, ptr %name, align 8, !dbg !43
  %v.i6412 = ptrtoint ptr %name11 to i64, !dbg !43
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !43
  %call14 = call i1 @__stdlib_str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !43
  %p.i6415 = zext i1 %call14 to i64, !dbg !43
  %cond16 = trunc i64 %p.i6415 to i1, !dbg !43
  br i1 %cond16, label %then17, label %else18, !dbg !43

then17:                                           ; preds = %merge10
  ret i1 true, !dbg !44

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !44

merge19:                                          ; preds = %else18
  %name20 = load ptr, ptr %name, align 8, !dbg !44
  %v.i6421 = ptrtoint ptr %name20 to i64, !dbg !44
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !44
  %call23 = call i1 @__stdlib_str_eq(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !44
  %p.i6424 = zext i1 %call23 to i64, !dbg !44
  %cond25 = trunc i64 %p.i6424 to i1, !dbg !44
  br i1 %cond25, label %then26, label %else27, !dbg !44

then26:                                           ; preds = %merge19
  ret i1 true, !dbg !45

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !45

merge28:                                          ; preds = %else27
  %name29 = load ptr, ptr %name, align 8, !dbg !45
  %v.i6430 = ptrtoint ptr %name29 to i64, !dbg !45
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !45
  %call32 = call i1 @__stdlib_str_eq(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !45
  %p.i6433 = zext i1 %call32 to i64, !dbg !45
  %cond34 = trunc i64 %p.i6433 to i1, !dbg !45
  br i1 %cond34, label %then35, label %else36, !dbg !45

then35:                                           ; preds = %merge28
  ret i1 true, !dbg !46

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !46

merge37:                                          ; preds = %else36
  %name38 = load ptr, ptr %name, align 8, !dbg !46
  %v.i6439 = ptrtoint ptr %name38 to i64, !dbg !46
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !46
  %call41 = call i1 @__stdlib_str_eq(ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !46
  %p.i6442 = zext i1 %call41 to i64, !dbg !46
  %cond43 = trunc i64 %p.i6442 to i1, !dbg !46
  br i1 %cond43, label %then44, label %else45, !dbg !46

then44:                                           ; preds = %merge37
  ret i1 true, !dbg !47

else45:                                           ; preds = %merge37
  br label %merge46, !dbg !47

merge46:                                          ; preds = %else45
  %name47 = load ptr, ptr %name, align 8, !dbg !47
  %v.i6448 = ptrtoint ptr %name47 to i64, !dbg !47
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !47
  %call50 = call i1 @__stdlib_str_eq(ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !47
  %p.i6451 = zext i1 %call50 to i64, !dbg !47
  %cond52 = trunc i64 %p.i6451 to i1, !dbg !47
  br i1 %cond52, label %then53, label %else54, !dbg !47

then53:                                           ; preds = %merge46
  ret i1 true, !dbg !48

else54:                                           ; preds = %merge46
  br label %merge55, !dbg !48

merge55:                                          ; preds = %else54
  %name56 = load ptr, ptr %name, align 8, !dbg !48
  %v.i6457 = ptrtoint ptr %name56 to i64, !dbg !48
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !48
  %call59 = call i1 @__stdlib_str_eq(ptr %a.ptr58, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !48
  %p.i6460 = zext i1 %call59 to i64, !dbg !48
  %cond61 = trunc i64 %p.i6460 to i1, !dbg !48
  br i1 %cond61, label %then62, label %else63, !dbg !48

then62:                                           ; preds = %merge55
  ret i1 true, !dbg !49

else63:                                           ; preds = %merge55
  br label %merge64, !dbg !49

merge64:                                          ; preds = %else63
  %name65 = load ptr, ptr %name, align 8, !dbg !49
  %v.i6466 = ptrtoint ptr %name65 to i64, !dbg !49
  %a.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !49
  %call68 = call i1 @__stdlib_str_eq(ptr %a.ptr67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.i6469 = zext i1 %call68 to i64, !dbg !49
  %cond70 = trunc i64 %p.i6469 to i1, !dbg !49
  br i1 %cond70, label %then71, label %else72, !dbg !49

then71:                                           ; preds = %merge64
  ret i1 true, !dbg !50

else72:                                           ; preds = %merge64
  br label %merge73, !dbg !50

merge73:                                          ; preds = %else72
  %name74 = load ptr, ptr %name, align 8, !dbg !50
  %v.i6475 = ptrtoint ptr %name74 to i64, !dbg !50
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !50
  %call77 = call i1 @__stdlib_str_eq(ptr %a.ptr76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !50
  %p.i6478 = zext i1 %call77 to i64, !dbg !50
  %cond79 = trunc i64 %p.i6478 to i1, !dbg !50
  br i1 %cond79, label %then80, label %else81, !dbg !50

then80:                                           ; preds = %merge73
  ret i1 true, !dbg !51

else81:                                           ; preds = %merge73
  br label %merge82, !dbg !51

merge82:                                          ; preds = %else81
  %name83 = load ptr, ptr %name, align 8, !dbg !51
  %v.i6484 = ptrtoint ptr %name83 to i64, !dbg !51
  %a.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !51
  %call86 = call i1 @__stdlib_str_eq(ptr %a.ptr85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !51
  %p.i6487 = zext i1 %call86 to i64, !dbg !51
  %cond88 = trunc i64 %p.i6487 to i1, !dbg !51
  br i1 %cond88, label %then89, label %else90, !dbg !51

then89:                                           ; preds = %merge82
  ret i1 true, !dbg !52

else90:                                           ; preds = %merge82
  br label %merge91, !dbg !52

merge91:                                          ; preds = %else90
  ret i1 false, !dbg !30
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/stdlib_registry.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__stdlib_str_eq", linkageName: "__stdlib_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 12, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "stdlib_declare_fn", linkageName: "stdlib_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "existing", scope: !6, file: !1, line: 17, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "fn_ty", scope: !6, file: !1, line: 19, type: !9)
!11 = !DILocation(line: 17, column: 5, scope: !6)
!12 = !DILocation(line: 17, scope: !6)
!13 = !DILocation(line: 18, column: 24, scope: !6)
!14 = !DILocation(line: 19, column: 5, scope: !6)
!15 = !DILocation(line: 19, scope: !6)
!16 = distinct !DISubprogram(name: "stdlib_declare_module", linkageName: "stdlib_declare_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 28, column: 9, scope: !16)
!18 = !DILocation(line: 32, column: 9, scope: !16)
!19 = !DILocation(line: 36, column: 9, scope: !16)
!20 = !DILocation(line: 40, column: 9, scope: !16)
!21 = !DILocation(line: 44, column: 9, scope: !16)
!22 = !DILocation(line: 48, column: 9, scope: !16)
!23 = !DILocation(line: 52, column: 9, scope: !16)
!24 = !DILocation(line: 56, column: 9, scope: !16)
!25 = !DILocation(line: 60, column: 9, scope: !16)
!26 = !DILocation(line: 64, column: 9, scope: !16)
!27 = !DILocation(line: 68, column: 9, scope: !16)
!28 = !DILocation(line: 70, column: 5, scope: !16)
!29 = distinct !DISubprogram(name: "stdlib_declare_math", linkageName: "stdlib_declare_math", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 86, column: 5, scope: !31)
!31 = distinct !DISubprogram(name: "stdlib_is_known_module", linkageName: "stdlib_is_known_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = distinct !DISubprogram(name: "stdlib_declare_collections", linkageName: "stdlib_declare_collections", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = distinct !DISubprogram(name: "stdlib_declare_io", linkageName: "stdlib_declare_io", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = distinct !DISubprogram(name: "stdlib_declare_fs", linkageName: "stdlib_declare_fs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = distinct !DISubprogram(name: "stdlib_declare_hash", linkageName: "stdlib_declare_hash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = distinct !DISubprogram(name: "stdlib_declare_unicode", linkageName: "stdlib_declare_unicode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = distinct !DISubprogram(name: "stdlib_declare_time", linkageName: "stdlib_declare_time", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = distinct !DISubprogram(name: "stdlib_declare_json", linkageName: "stdlib_declare_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = distinct !DISubprogram(name: "stdlib_declare_json_error", linkageName: "stdlib_declare_json_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = distinct !DISubprogram(name: "stdlib_declare_json_object", linkageName: "stdlib_declare_json_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = distinct !DISubprogram(name: "stdlib_declare_json_naive", linkageName: "stdlib_declare_json_naive", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 75, column: 40, scope: !31)
!43 = !DILocation(line: 76, column: 47, scope: !31)
!44 = !DILocation(line: 77, column: 38, scope: !31)
!45 = !DILocation(line: 78, column: 38, scope: !31)
!46 = !DILocation(line: 79, column: 40, scope: !31)
!47 = !DILocation(line: 80, column: 43, scope: !31)
!48 = !DILocation(line: 81, column: 40, scope: !31)
!49 = !DILocation(line: 82, column: 40, scope: !31)
!50 = !DILocation(line: 83, column: 46, scope: !31)
!51 = !DILocation(line: 84, column: 47, scope: !31)
!52 = !DILocation(line: 85, column: 46, scope: !31)
