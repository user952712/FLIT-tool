; ModuleID = 'module_2_i2c_pca_isa_1.ll'
source_filename = "i2c_pca_isa_1.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@irq = dso_local global i32 0, align 4, !dbg !0
@global_id = dso_local global i32 0, align 4, !dbg !9
@global_dev = dso_local global i32 0, align 4, !dbg !11
@.str = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.1 = private unnamed_addr constant [16 x i8] c"i2c_pca_isa_1.c\00", align 1
@__PRETTY_FUNCTION__.task_main = private unnamed_addr constant [17 x i8] c"void task_main()\00", align 1
@cnt1 = dso_local global i32 0, align 4, !dbg !13
@__PRETTY_FUNCTION__.req2_isr = private unnamed_addr constant [19 x i8] c"void req2_isr(int)\00", align 1
@cnt2 = dso_local global i32 0, align 4, !dbg !15
@__PRETTY_FUNCTION__.req3_isr = private unnamed_addr constant [19 x i8] c"void req3_isr(int)\00", align 1
@cnt3 = dso_local global i32 0, align 4, !dbg !17
@cnt4 = dso_local global i32 0, align 4, !dbg !19
@global_clock = dso_local global i32 0, align 4, !dbg !6
@cnt5 = dso_local global i32 0, align 4, !dbg !21
@cnt6 = dso_local global i32 0, align 4, !dbg !23
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [2 x void ()*] [void ()* @isr1, void ()* @task_main]
@__thread_functions__ = constant void ()** getelementptr inbounds ([2 x void ()*], [2 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 2
@__thread_priorities_internal_array = private constant [2 x i32] [i32 1, i32 0]
@__thread_priorities__ = constant i32* getelementptr inbounds ([2 x i32], [2 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_main() #0 !dbg !29 {
entry:
  call void @_sym_notify_basic_block(i64 89825360)
  %callId.addr.i1 = alloca i32, align 4
  %callId.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !32
  call void @__schedule__(i32 9, i32 285, i32 1, i32 1, i8* bitcast (i32* @irq to i8*), i32 4), !dbg !32
  store i32 1, i32* @irq, align 4, !dbg !32
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !33
  call void @__schedule__(i32 10, i32 287, i32 1, i32 1, i8* bitcast (i32* @global_id to i8*), i32 4), !dbg !33
  store i32 1, i32* @global_id, align 4, !dbg !33
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !34
  call void @__schedule__(i32 11, i32 288, i32 1, i32 1, i8* bitcast (i32* @global_dev to i8*), i32 4), !dbg !34
  store i32 1, i32* @global_dev, align 4, !dbg !34
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i1 true), !dbg !35
  call void @__schedule__(i32 12, i32 290, i32 1, i32 0, i8* bitcast (i32* @global_dev to i8*), i32 4), !dbg !35
  %1 = load i32, i32* @global_dev, align 4, !dbg !35
  %2 = icmp eq i8* null, %0, !dbg !37
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !37

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !37
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !37
  br label %entry.split.split, !dbg !37

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !37
  %cmp = icmp ne i32 %1, 1, !dbg !37
  %6 = icmp eq i8* null, %5, !dbg !38
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !38

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 89854832, i32 0, i32 1, i32 290), !dbg !38
  br label %entry.split.split.split.split, !dbg !38

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !38

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 89851680), !dbg !39
  call void @_sym_notify_call(i64 89837744), !dbg !39
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !39
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !39
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !39
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !39
  call void @__dd4av_assert_fail__(i32 291, i32 1), !dbg !39
  call void @_sym_notify_ret(i64 89837744), !dbg !39
  unreachable, !dbg !39

if.end:                                           ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 89851760), !dbg !43
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !43
  call void @__schedule__(i32 13, i32 293, i32 1, i32 0, i8* bitcast (i32* @irq to i8*), i32 4), !dbg !43
  %8 = load i32, i32* @irq, align 4, !dbg !43
  %9 = icmp eq i8* null, %7, !dbg !45
  br i1 %9, label %if.end.split.split, label %if.end.split, !dbg !45

if.end.split:                                     ; preds = %if.end
  %10 = call i8* @_sym_build_integer(i64 4294967295, i8 32), !dbg !45
  %11 = call i8* @_sym_build_signed_greater_than(i8* %7, i8* %10), !dbg !45
  br label %if.end.split.split, !dbg !45

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %12 = phi i8* [ null, %if.end ], [ %11, %if.end.split ], !dbg !45
  %cmp1 = icmp sgt i32 %8, -1, !dbg !45
  %13 = icmp eq i8* null, %12, !dbg !46
  br i1 %13, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !46

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %cmp1, i64 89855456, i32 1, i32 1, i32 293), !dbg !46
  br label %if.end.split.split.split.split, !dbg !46

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp1, label %if.then2, label %if.end6, !dbg !46

if.then2:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 89851840), !dbg !47
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i1 true), !dbg !47
  call void @__schedule__(i32 14, i32 294, i32 1, i32 0, i8* bitcast (i32* @global_id to i8*), i32 4), !dbg !47
  %15 = load i32, i32* @global_id, align 4, !dbg !47
  %16 = icmp eq i8* null, %14, !dbg !50
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !50

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !50
  %18 = call i8* @_sym_build_not_equal(i8* %14, i8* %17), !dbg !50
  br label %if.then2.split.split, !dbg !50

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %19 = phi i8* [ null, %if.then2 ], [ %18, %if.then2.split ], !dbg !50
  %cmp3 = icmp ne i32 %15, 1, !dbg !50
  %20 = icmp eq i8* null, %19, !dbg !51
  br i1 %20, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !51

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  call void @_sym_push_path_constraint_schedule(i8* %19, i1 %cmp3, i64 89858096, i32 2, i32 1, i32 294), !dbg !51
  br label %if.then2.split.split.split.split, !dbg !51

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !51

if.then4:                                         ; preds = %if.then2.split.split.split.split
  call void @_sym_notify_basic_block(i64 89851920), !dbg !52
  call void @_sym_notify_call(i64 89858384), !dbg !52
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !52
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !52
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !52
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !52
  call void @__dd4av_assert_fail__(i32 295, i32 1), !dbg !52
  call void @_sym_notify_ret(i64 89858384), !dbg !52
  unreachable, !dbg !52

if.end5:                                          ; preds = %if.then2.split.split.split.split
  call void @_sym_notify_basic_block(i64 89852000), !dbg !56
  br label %if.end6, !dbg !56

if.end6:                                          ; preds = %if.end5, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 89852080), !dbg !57
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !57
  call void @__schedule__(i32 15, i32 306, i32 1, i32 1, i8* bitcast (i32* @global_id to i8*), i32 4), !dbg !57
  store i32 -1, i32* @global_id, align 4, !dbg !57
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !60
  call void @__schedule__(i32 16, i32 307, i32 1, i32 1, i8* bitcast (i32* @global_dev to i8*), i32 4), !dbg !60
  store i32 -1, i32* @global_dev, align 4, !dbg !60
  %21 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !61
  call void @__schedule__(i32 17, i32 299, i32 1, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !61
  %22 = load i32, i32* @cnt1, align 4, !dbg !61
  %23 = icmp eq i8* null, %21, !dbg !61
  br i1 %23, label %if.end6.split.split, label %if.end6.split, !dbg !61

if.end6.split:                                    ; preds = %if.end6
  %24 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !61
  %25 = call i8* @_sym_build_add(i8* %21, i8* %24), !dbg !61
  br label %if.end6.split.split, !dbg !61

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %26 = phi i8* [ null, %if.end6 ], [ %25, %if.end6.split ], !dbg !61
  %inc = add nsw i32 %22, 1, !dbg !61
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %26, i1 true), !dbg !61
  call void @__schedule__(i32 18, i32 299, i32 1, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !61
  store i32 %inc, i32* @cnt1, align 4, !dbg !61
  %27 = bitcast i32* %callId.addr.i to i8*
  %28 = ptrtoint i32* %callId.addr.i to i64
  call void @_sym_write_memory(i64 %28, i64 4, i8* null, i1 true)
  store i32 0, i32* %callId.addr.i, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !62
  call void @__schedule__(i32 19, i32 315, i32 1, i32 1, i8* bitcast (i32* @irq to i8*), i32 4), !dbg !62
  store i32 2, i32* @irq, align 4, !dbg !62
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !67
  call void @__schedule__(i32 20, i32 317, i32 1, i32 1, i8* bitcast (i32* @global_id to i8*), i32 4), !dbg !67
  store i32 2, i32* @global_id, align 4, !dbg !67
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !68
  call void @__schedule__(i32 21, i32 318, i32 1, i32 1, i8* bitcast (i32* @global_dev to i8*), i32 4), !dbg !68
  store i32 2, i32* @global_dev, align 4, !dbg !68
  %29 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i1 true), !dbg !69
  call void @__schedule__(i32 22, i32 320, i32 1, i32 0, i8* bitcast (i32* @global_dev to i8*), i32 4), !dbg !69
  %30 = load i32, i32* @global_dev, align 4, !dbg !69
  %31 = icmp eq i8* null, %29, !dbg !71
  br i1 %31, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !71

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  %32 = call i8* @_sym_build_integer(i64 2, i8 32), !dbg !71
  %33 = call i8* @_sym_build_not_equal(i8* %29, i8* %32), !dbg !71
  br label %if.end6.split.split.split.split, !dbg !71

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  %34 = phi i8* [ null, %if.end6.split.split ], [ %33, %if.end6.split.split.split ], !dbg !71
  %cmp.i = icmp ne i32 %30, 2, !dbg !71
  %35 = icmp eq i8* null, %34, !dbg !72
  br i1 %35, label %if.end6.split.split.split.split.split.split, label %if.end6.split.split.split.split.split, !dbg !72

if.end6.split.split.split.split.split:            ; preds = %if.end6.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %34, i1 %cmp.i, i64 89975088, i32 3, i32 1, i32 320), !dbg !72
  br label %if.end6.split.split.split.split.split.split, !dbg !72

if.end6.split.split.split.split.split.split:      ; preds = %if.end6.split.split.split.split.split, %if.end6.split.split.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !72

if.then.i:                                        ; preds = %if.end6.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 89991104), !dbg !73
  call void @_sym_notify_call(i64 89991392), !dbg !73
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !73
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !73
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !73
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !73
  call void @__dd4av_assert_fail__(i32 321, i32 1), !dbg !73
  call void @_sym_notify_ret(i64 89991392), !dbg !73
  unreachable, !dbg !73

if.end.i:                                         ; preds = %if.end6.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 89974096), !dbg !77
  %36 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !77
  call void @__schedule__(i32 23, i32 323, i32 1, i32 0, i8* bitcast (i32* @irq to i8*), i32 4), !dbg !77
  %37 = load i32, i32* @irq, align 4, !dbg !77
  %38 = icmp eq i8* null, %36, !dbg !79
  br i1 %38, label %if.end.i.split.split, label %if.end.i.split, !dbg !79

if.end.i.split:                                   ; preds = %if.end.i
  %39 = call i8* @_sym_build_integer(i64 4294967295, i8 32), !dbg !79
  %40 = call i8* @_sym_build_signed_greater_than(i8* %36, i8* %39), !dbg !79
  br label %if.end.i.split.split, !dbg !79

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %41 = phi i8* [ null, %if.end.i ], [ %40, %if.end.i.split ], !dbg !79
  %cmp1.i = icmp sgt i32 %37, -1, !dbg !79
  %42 = icmp eq i8* null, %41, !dbg !80
  br i1 %42, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !80

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %41, i1 %cmp1.i, i64 89975264, i32 4, i32 1, i32 323), !dbg !80
  br label %if.end.i.split.split.split.split, !dbg !80

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %req2_isr.exit, !dbg !80

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 89989984), !dbg !81
  %43 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i1 true), !dbg !81
  call void @__schedule__(i32 24, i32 324, i32 1, i32 0, i8* bitcast (i32* @global_id to i8*), i32 4), !dbg !81
  %44 = load i32, i32* @global_id, align 4, !dbg !81
  %45 = icmp eq i8* null, %43, !dbg !84
  br i1 %45, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !84

if.then2.i.split:                                 ; preds = %if.then2.i
  %46 = call i8* @_sym_build_integer(i64 2, i8 32), !dbg !84
  %47 = call i8* @_sym_build_not_equal(i8* %43, i8* %46), !dbg !84
  br label %if.then2.i.split.split, !dbg !84

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %48 = phi i8* [ null, %if.then2.i ], [ %47, %if.then2.i.split ], !dbg !84
  %cmp3.i = icmp ne i32 %44, 2, !dbg !84
  %49 = icmp eq i8* null, %48, !dbg !85
  br i1 %49, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !85

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %48, i1 %cmp3.i, i64 89974320, i32 5, i32 1, i32 324), !dbg !85
  br label %if.then2.i.split.split.split.split, !dbg !85

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  br i1 %cmp3.i, label %if.then4.i, label %if.end5.i, !dbg !85

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 89990640), !dbg !86
  call void @_sym_notify_call(i64 89990928), !dbg !86
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !86
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !86
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !86
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !86
  call void @__dd4av_assert_fail__(i32 325, i32 1), !dbg !86
  call void @_sym_notify_ret(i64 89990928), !dbg !86
  unreachable, !dbg !86

if.end5.i:                                        ; preds = %if.then2.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 89990400), !dbg !90
  br label %req2_isr.exit, !dbg !90

req2_isr.exit:                                    ; preds = %if.end5.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 89980432), !dbg !91
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !91
  call void @__schedule__(i32 25, i32 306, i32 1, i32 1, i8* bitcast (i32* @global_id to i8*), i32 4), !dbg !91
  store i32 -1, i32* @global_id, align 4, !dbg !91
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !93
  call void @__schedule__(i32 26, i32 307, i32 1, i32 1, i8* bitcast (i32* @global_dev to i8*), i32 4), !dbg !93
  store i32 -1, i32* @global_dev, align 4, !dbg !93
  %50 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !94
  call void @__schedule__(i32 27, i32 329, i32 1, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !94
  %51 = load i32, i32* @cnt2, align 4, !dbg !94
  %52 = icmp eq i8* null, %50, !dbg !94
  br i1 %52, label %req2_isr.exit.split.split, label %req2_isr.exit.split, !dbg !94

req2_isr.exit.split:                              ; preds = %req2_isr.exit
  %53 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !94
  %54 = call i8* @_sym_build_add(i8* %50, i8* %53), !dbg !94
  br label %req2_isr.exit.split.split, !dbg !94

req2_isr.exit.split.split:                        ; preds = %req2_isr.exit.split, %req2_isr.exit
  %55 = phi i8* [ null, %req2_isr.exit ], [ %54, %req2_isr.exit.split ], !dbg !94
  %inc.i = add nsw i32 %51, 1, !dbg !94
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %55, i1 true), !dbg !94
  call void @__schedule__(i32 28, i32 329, i32 1, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !94
  store i32 %inc.i, i32* @cnt2, align 4, !dbg !94
  %56 = bitcast i32* %callId.addr.i to i8*, !dbg !95
  %57 = bitcast i32* %callId.addr.i1 to i8*
  %58 = ptrtoint i32* %callId.addr.i1 to i64
  call void @_sym_write_memory(i64 %58, i64 4, i8* null, i1 true)
  store i32 0, i32* %callId.addr.i1, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !96
  call void @__schedule__(i32 29, i32 340, i32 1, i32 1, i8* bitcast (i32* @irq to i8*), i32 4), !dbg !96
  store i32 3, i32* @irq, align 4, !dbg !96
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !99
  call void @__schedule__(i32 30, i32 342, i32 1, i32 1, i8* bitcast (i32* @global_id to i8*), i32 4), !dbg !99
  store i32 3, i32* @global_id, align 4, !dbg !99
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !100
  call void @__schedule__(i32 31, i32 343, i32 1, i32 1, i8* bitcast (i32* @global_dev to i8*), i32 4), !dbg !100
  store i32 3, i32* @global_dev, align 4, !dbg !100
  %59 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i1 true), !dbg !101
  call void @__schedule__(i32 32, i32 345, i32 1, i32 0, i8* bitcast (i32* @global_dev to i8*), i32 4), !dbg !101
  %60 = load i32, i32* @global_dev, align 4, !dbg !101
  %61 = icmp eq i8* null, %59, !dbg !103
  br i1 %61, label %req2_isr.exit.split.split.split.split, label %req2_isr.exit.split.split.split, !dbg !103

req2_isr.exit.split.split.split:                  ; preds = %req2_isr.exit.split.split
  %62 = call i8* @_sym_build_integer(i64 3, i8 32), !dbg !103
  %63 = call i8* @_sym_build_not_equal(i8* %59, i8* %62), !dbg !103
  br label %req2_isr.exit.split.split.split.split, !dbg !103

req2_isr.exit.split.split.split.split:            ; preds = %req2_isr.exit.split.split.split, %req2_isr.exit.split.split
  %64 = phi i8* [ null, %req2_isr.exit.split.split ], [ %63, %req2_isr.exit.split.split.split ], !dbg !103
  %cmp.i2 = icmp ne i32 %60, 3, !dbg !103
  %65 = icmp eq i8* null, %64, !dbg !104
  br i1 %65, label %req2_isr.exit.split.split.split.split.split.split, label %req2_isr.exit.split.split.split.split.split, !dbg !104

req2_isr.exit.split.split.split.split.split:      ; preds = %req2_isr.exit.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %64, i1 %cmp.i2, i64 89982288, i32 6, i32 1, i32 345), !dbg !104
  br label %req2_isr.exit.split.split.split.split.split.split, !dbg !104

req2_isr.exit.split.split.split.split.split.split: ; preds = %req2_isr.exit.split.split.split.split.split, %req2_isr.exit.split.split.split.split
  br i1 %cmp.i2, label %if.then.i3, label %if.end.i5, !dbg !104

if.then.i3:                                       ; preds = %req2_isr.exit.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 89857664), !dbg !105
  call void @_sym_notify_call(i64 89985344), !dbg !105
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !105
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !105
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !105
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !105
  call void @__dd4av_assert_fail__(i32 346, i32 1), !dbg !105
  call void @_sym_notify_ret(i64 89985344), !dbg !105
  unreachable, !dbg !105

if.end.i5:                                        ; preds = %req2_isr.exit.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 89989376), !dbg !109
  %66 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !109
  call void @__schedule__(i32 33, i32 348, i32 1, i32 0, i8* bitcast (i32* @irq to i8*), i32 4), !dbg !109
  %67 = load i32, i32* @irq, align 4, !dbg !109
  %68 = icmp eq i8* null, %66, !dbg !111
  br i1 %68, label %if.end.i5.split.split, label %if.end.i5.split, !dbg !111

if.end.i5.split:                                  ; preds = %if.end.i5
  %69 = call i8* @_sym_build_integer(i64 4294967295, i8 32), !dbg !111
  %70 = call i8* @_sym_build_signed_greater_than(i8* %66, i8* %69), !dbg !111
  br label %if.end.i5.split.split, !dbg !111

if.end.i5.split.split:                            ; preds = %if.end.i5.split, %if.end.i5
  %71 = phi i8* [ null, %if.end.i5 ], [ %70, %if.end.i5.split ], !dbg !111
  %cmp1.i4 = icmp sgt i32 %67, -1, !dbg !111
  %72 = icmp eq i8* null, %71, !dbg !112
  br i1 %72, label %if.end.i5.split.split.split.split, label %if.end.i5.split.split.split, !dbg !112

if.end.i5.split.split.split:                      ; preds = %if.end.i5.split.split
  call void @_sym_push_path_constraint_schedule(i8* %71, i1 %cmp1.i4, i64 89982832, i32 7, i32 1, i32 348), !dbg !112
  br label %if.end.i5.split.split.split.split, !dbg !112

if.end.i5.split.split.split.split:                ; preds = %if.end.i5.split.split.split, %if.end.i5.split.split
  br i1 %cmp1.i4, label %if.then2.i7, label %req3_isr.exit, !dbg !112

if.then2.i7:                                      ; preds = %if.end.i5.split.split.split.split
  call void @_sym_notify_basic_block(i64 89856368), !dbg !113
  %73 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i1 true), !dbg !113
  call void @__schedule__(i32 34, i32 349, i32 1, i32 0, i8* bitcast (i32* @global_id to i8*), i32 4), !dbg !113
  %74 = load i32, i32* @global_id, align 4, !dbg !113
  %75 = icmp eq i8* null, %73, !dbg !116
  br i1 %75, label %if.then2.i7.split.split, label %if.then2.i7.split, !dbg !116

if.then2.i7.split:                                ; preds = %if.then2.i7
  %76 = call i8* @_sym_build_integer(i64 3, i8 32), !dbg !116
  %77 = call i8* @_sym_build_not_equal(i8* %73, i8* %76), !dbg !116
  br label %if.then2.i7.split.split, !dbg !116

if.then2.i7.split.split:                          ; preds = %if.then2.i7.split, %if.then2.i7
  %78 = phi i8* [ null, %if.then2.i7 ], [ %77, %if.then2.i7.split ], !dbg !116
  %cmp3.i6 = icmp ne i32 %74, 3, !dbg !116
  %79 = icmp eq i8* null, %78, !dbg !117
  br i1 %79, label %if.then2.i7.split.split.split.split, label %if.then2.i7.split.split.split, !dbg !117

if.then2.i7.split.split.split:                    ; preds = %if.then2.i7.split.split
  call void @_sym_push_path_constraint_schedule(i8* %78, i1 %cmp3.i6, i64 89856880, i32 8, i32 1, i32 349), !dbg !117
  br label %if.then2.i7.split.split.split.split, !dbg !117

if.then2.i7.split.split.split.split:              ; preds = %if.then2.i7.split.split.split, %if.then2.i7.split.split
  br i1 %cmp3.i6, label %if.then4.i8, label %if.end5.i9, !dbg !117

if.then4.i8:                                      ; preds = %if.then2.i7.split.split.split.split
  call void @_sym_notify_basic_block(i64 89857200), !dbg !118
  call void @_sym_notify_call(i64 89857488), !dbg !118
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !118
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !118
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !118
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !118
  call void @__dd4av_assert_fail__(i32 350, i32 1), !dbg !118
  call void @_sym_notify_ret(i64 89857488), !dbg !118
  unreachable, !dbg !118

if.end5.i9:                                       ; preds = %if.then2.i7.split.split.split.split
  call void @_sym_notify_basic_block(i64 89856960), !dbg !122
  br label %req3_isr.exit, !dbg !122

req3_isr.exit:                                    ; preds = %if.end5.i9, %if.end.i5.split.split.split.split
  call void @_sym_notify_basic_block(i64 89987792), !dbg !123
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !123
  call void @__schedule__(i32 35, i32 306, i32 1, i32 1, i8* bitcast (i32* @global_id to i8*), i32 4), !dbg !123
  store i32 -1, i32* @global_id, align 4, !dbg !123
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !125
  call void @__schedule__(i32 36, i32 307, i32 1, i32 1, i8* bitcast (i32* @global_dev to i8*), i32 4), !dbg !125
  store i32 -1, i32* @global_dev, align 4, !dbg !125
  %80 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !126
  call void @__schedule__(i32 37, i32 354, i32 1, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !126
  %81 = load i32, i32* @cnt3, align 4, !dbg !126
  %82 = icmp eq i8* null, %80, !dbg !126
  br i1 %82, label %req3_isr.exit.split.split, label %req3_isr.exit.split, !dbg !126

req3_isr.exit.split:                              ; preds = %req3_isr.exit
  %83 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !126
  %84 = call i8* @_sym_build_add(i8* %80, i8* %83), !dbg !126
  br label %req3_isr.exit.split.split, !dbg !126

req3_isr.exit.split.split:                        ; preds = %req3_isr.exit.split, %req3_isr.exit
  %85 = phi i8* [ null, %req3_isr.exit ], [ %84, %req3_isr.exit.split ], !dbg !126
  %inc.i10 = add nsw i32 %81, 1, !dbg !126
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %85, i1 true), !dbg !126
  call void @__schedule__(i32 38, i32 354, i32 1, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !126
  store i32 %inc.i10, i32* @cnt3, align 4, !dbg !126
  %86 = bitcast i32* %callId.addr.i1 to i8*, !dbg !127
  call void @__schedule__(i32 -1, i32 303, i32 1, i32 3, i8* null, i32 -1), !dbg !128
  ret void, !dbg !128
}

; Function Attrs: noreturn nounwind
declare dso_local void @__assert_fail(i8*, i8*, i32, i8*) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @req2_isr(i32 %callId) #0 !dbg !63 {
entry:
  %callId.addr = alloca i32, align 4
  store i32 %callId, i32* %callId.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %callId.addr, metadata !129, metadata !DIExpression()), !dbg !130
  store i32 2, i32* @irq, align 4, !dbg !131
  store i32 2, i32* @global_id, align 4, !dbg !132
  store i32 2, i32* @global_dev, align 4, !dbg !133
  %0 = load i32, i32* @global_dev, align 4, !dbg !134
  %cmp = icmp ne i32 %0, 2, !dbg !135
  br i1 %cmp, label %if.then, label %if.end, !dbg !136

if.then:                                          ; preds = %entry
  call void @__assert_fail(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0), i8* getelementptr inbounds ([16 x i8], [16 x i8]* @.str.1, i64 0, i64 0), i32 321, i8* getelementptr inbounds ([19 x i8], [19 x i8]* @__PRETTY_FUNCTION__.req2_isr, i64 0, i64 0)) #5, !dbg !137
  unreachable, !dbg !137

if.end:                                           ; preds = %entry
  %1 = load i32, i32* @irq, align 4, !dbg !138
  %cmp1 = icmp sgt i32 %1, -1, !dbg !139
  br i1 %cmp1, label %if.then2, label %if.end6, !dbg !140

if.then2:                                         ; preds = %if.end
  %2 = load i32, i32* @global_id, align 4, !dbg !141
  %cmp3 = icmp ne i32 %2, 2, !dbg !142
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !143

if.then4:                                         ; preds = %if.then2
  call void @__assert_fail(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0), i8* getelementptr inbounds ([16 x i8], [16 x i8]* @.str.1, i64 0, i64 0), i32 325, i8* getelementptr inbounds ([19 x i8], [19 x i8]* @__PRETTY_FUNCTION__.req2_isr, i64 0, i64 0)) #5, !dbg !144
  unreachable, !dbg !144

if.end5:                                          ; preds = %if.then2
  br label %if.end6, !dbg !145

if.end6:                                          ; preds = %if.end5, %if.end
  call void @pca_isa_exit(), !dbg !146
  %3 = load i32, i32* @cnt2, align 4, !dbg !147
  %inc = add nsw i32 %3, 1, !dbg !147
  store i32 %inc, i32* @cnt2, align 4, !dbg !147
  ret void, !dbg !148
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @req3_isr(i32 %callId) #0 !dbg !97 {
entry:
  %callId.addr = alloca i32, align 4
  store i32 %callId, i32* %callId.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %callId.addr, metadata !149, metadata !DIExpression()), !dbg !150
  store i32 3, i32* @irq, align 4, !dbg !151
  store i32 3, i32* @global_id, align 4, !dbg !152
  store i32 3, i32* @global_dev, align 4, !dbg !153
  %0 = load i32, i32* @global_dev, align 4, !dbg !154
  %cmp = icmp ne i32 %0, 3, !dbg !155
  br i1 %cmp, label %if.then, label %if.end, !dbg !156

if.then:                                          ; preds = %entry
  call void @__assert_fail(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0), i8* getelementptr inbounds ([16 x i8], [16 x i8]* @.str.1, i64 0, i64 0), i32 346, i8* getelementptr inbounds ([19 x i8], [19 x i8]* @__PRETTY_FUNCTION__.req3_isr, i64 0, i64 0)) #5, !dbg !157
  unreachable, !dbg !157

if.end:                                           ; preds = %entry
  %1 = load i32, i32* @irq, align 4, !dbg !158
  %cmp1 = icmp sgt i32 %1, -1, !dbg !159
  br i1 %cmp1, label %if.then2, label %if.end6, !dbg !160

if.then2:                                         ; preds = %if.end
  %2 = load i32, i32* @global_id, align 4, !dbg !161
  %cmp3 = icmp ne i32 %2, 3, !dbg !162
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !163

if.then4:                                         ; preds = %if.then2
  call void @__assert_fail(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0), i8* getelementptr inbounds ([16 x i8], [16 x i8]* @.str.1, i64 0, i64 0), i32 350, i8* getelementptr inbounds ([19 x i8], [19 x i8]* @__PRETTY_FUNCTION__.req3_isr, i64 0, i64 0)) #5, !dbg !164
  unreachable, !dbg !164

if.end5:                                          ; preds = %if.then2
  br label %if.end6, !dbg !165

if.end6:                                          ; preds = %if.end5, %if.end
  call void @pca_isa_exit(), !dbg !166
  %3 = load i32, i32* @cnt3, align 4, !dbg !167
  %inc = add nsw i32 %3, 1, !dbg !167
  store i32 %inc, i32* @cnt3, align 4, !dbg !167
  ret void, !dbg !168
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @pca_isa_exit() #0 !dbg !58 {
entry:
  store i32 -1, i32* @global_id, align 4, !dbg !169
  store i32 -1, i32* @global_dev, align 4, !dbg !170
  ret void, !dbg !171
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr1() #0 !dbg !172 {
entry:
  call void @_sym_notify_basic_block(i64 89879648), !dbg !173
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !173
  call void @__schedule__(i32 39, i32 363, i32 0, i32 1, i8* bitcast (i32* @irq to i8*), i32 4), !dbg !173
  store i32 -1, i32* @irq, align 4, !dbg !173
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !174
  call void @__schedule__(i32 40, i32 364, i32 0, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !174
  %1 = load i32, i32* @cnt4, align 4, !dbg !174
  %2 = icmp eq i8* null, %0, !dbg !174
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !174

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !174
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !174
  br label %entry.split.split, !dbg !174

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !174
  %inc = add nsw i32 %1, 1, !dbg !174
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %5, i1 true), !dbg !174
  call void @__schedule__(i32 41, i32 364, i32 0, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !174
  store i32 %inc, i32* @cnt4, align 4, !dbg !174
  call void @__schedule__(i32 -1, i32 366, i32 0, i32 3, i8* null, i32 -1), !dbg !175
  ret void, !dbg !175
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !176 {
entry:
  call void @_sym_notify_basic_block(i64 89880880), !dbg !177
  ret void, !dbg !177
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !178 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  ret i32 0, !dbg !181
}

declare void @_sym_initialize()

define internal void @__sym_ctor() {
  call void @_sym_initialize()
  ret void
}

; Function Attrs: argmemonly nofree nosync nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #3

; Function Attrs: argmemonly nofree nosync nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #3

declare i8* @_sym_build_integer(i64, i8)

declare i8* @_sym_build_integer128(i64, i64)

declare i8* @_sym_build_float(double, i1)

declare i8* @_sym_build_null_pointer()

declare i8* @_sym_build_true()

declare i8* @_sym_build_false()

declare i8* @_sym_build_bool(i1)

declare i8* @_sym_build_sext(i8*, i8)

declare i8* @_sym_build_zext(i8*, i8)

declare i8* @_sym_build_trunc(i8*, i8)

declare i8* @_sym_build_bswap(i8*)

declare i8* @_sym_build_int_to_float(i8*, i1, i1)

declare i8* @_sym_build_float_to_float(i8*, i1)

declare i8* @_sym_build_bits_to_float(i8*, i1)

declare i8* @_sym_build_float_to_bits(i8*)

declare i8* @_sym_build_float_to_signed_integer(i8*, i8)

declare i8* @_sym_build_float_to_unsigned_integer(i8*, i8)

declare i8* @_sym_build_fp_abs(i8*)

declare i8* @_sym_build_bool_and(i8*, i8*)

declare i8* @_sym_build_bool_or(i8*, i8*)

declare i8* @_sym_build_bool_xor(i8*, i8*)

declare i8* @_sym_build_bool_to_bit(i8*)

declare i8* @_sym_build_bit_to_bool(i8*)

declare i8* @_sym_concat_helper(i8*, i8*)

declare void @_sym_push_path_constraint(i8*, i1, i64)

declare void @_sym_push_path_constraint_schedule(i8*, i1, i64, i32, i32, i32)

declare i8* @_sym_build_add_overflow(i8*, i8*, i1, i1)

declare i8* @_sym_build_sub_overflow(i8*, i8*, i1, i1)

declare i8* @_sym_build_mul_overflow(i8*, i8*, i1, i1)

declare i8* @_sym_build_sadd_sat(i8*, i8*)

declare i8* @_sym_build_uadd_sat(i8*, i8*)

declare i8* @_sym_build_ssub_sat(i8*, i8*)

declare i8* @_sym_build_usub_sat(i8*, i8*)

declare i8* @_sym_build_sshl_sat(i8*, i8*)

declare i8* @_sym_build_ushl_sat(i8*, i8*)

declare i8* @_sym_build_funnel_shift_left(i8*, i8*, i8*)

declare i8* @_sym_build_funnel_shift_right(i8*, i8*, i8*)

declare i8* @_sym_build_abs(i8*)

declare void @_sym_set_parameter_expression(i8, i8*)

declare i8* @_sym_get_parameter_expression(i8)

declare void @_sym_set_return_expression(i8*)

declare i8* @_sym_get_return_expression()

declare i8* @_sym_build_add(i8*, i8*)

declare i8* @_sym_build_sub(i8*, i8*)

declare i8* @_sym_build_mul(i8*, i8*)

declare i8* @_sym_build_unsigned_div(i8*, i8*)

declare i8* @_sym_build_signed_div(i8*, i8*)

declare i8* @_sym_build_unsigned_rem(i8*, i8*)

declare i8* @_sym_build_signed_rem(i8*, i8*)

declare i8* @_sym_build_shift_left(i8*, i8*)

declare i8* @_sym_build_logical_shift_right(i8*, i8*)

declare i8* @_sym_build_arithmetic_shift_right(i8*, i8*)

declare i8* @_sym_build_and(i8*, i8*)

declare i8* @_sym_build_or(i8*, i8*)

declare i8* @_sym_build_xor(i8*, i8*)

declare i8* @_sym_build_fp_add(i8*, i8*)

declare i8* @_sym_build_fp_sub(i8*, i8*)

declare i8* @_sym_build_fp_mul(i8*, i8*)

declare i8* @_sym_build_fp_div(i8*, i8*)

declare i8* @_sym_build_fp_rem(i8*, i8*)

declare i8* @_sym_build_fp_neg(i8*)

declare i8* @_sym_build_equal(i8*, i8*)

declare i8* @_sym_build_not_equal(i8*, i8*)

declare i8* @_sym_build_unsigned_greater_than(i8*, i8*)

declare i8* @_sym_build_unsigned_greater_equal(i8*, i8*)

declare i8* @_sym_build_unsigned_less_than(i8*, i8*)

declare i8* @_sym_build_unsigned_less_equal(i8*, i8*)

declare i8* @_sym_build_signed_greater_than(i8*, i8*)

declare i8* @_sym_build_signed_greater_equal(i8*, i8*)

declare i8* @_sym_build_signed_less_than(i8*, i8*)

declare i8* @_sym_build_signed_less_equal(i8*, i8*)

declare i8* @_sym_build_float_ordered_greater_than(i8*, i8*)

declare i8* @_sym_build_float_ordered_greater_equal(i8*, i8*)

declare i8* @_sym_build_float_ordered_less_than(i8*, i8*)

declare i8* @_sym_build_float_ordered_less_equal(i8*, i8*)

declare i8* @_sym_build_float_ordered_equal(i8*, i8*)

declare i8* @_sym_build_float_ordered_not_equal(i8*, i8*)

declare i8* @_sym_build_float_ordered(i8*, i8*)

declare i8* @_sym_build_float_unordered(i8*, i8*)

declare i8* @_sym_build_float_unordered_greater_than(i8*, i8*)

declare i8* @_sym_build_float_unordered_greater_equal(i8*, i8*)

declare i8* @_sym_build_float_unordered_less_than(i8*, i8*)

declare i8* @_sym_build_float_unordered_less_equal(i8*, i8*)

declare i8* @_sym_build_float_unordered_equal(i8*, i8*)

declare i8* @_sym_build_float_unordered_not_equal(i8*, i8*)

declare void @_sym_memcpy(i8*, i8*, i64)

declare void @_sym_memset(i8*, i8*, i64)

declare void @_sym_memmove(i8*, i8*, i64)

declare i8* @_sym_read_memory(i64, i64, i1)

declare void @_sym_write_memory(i64, i64, i8*, i1)

declare i8* @_sym_build_zero_bytes(i64)

declare i8* @_sym_build_insert(i8*, i8*, i64, i1)

declare i8* @_sym_build_extract(i8*, i64, i64, i1)

declare void @_sym_notify_call(i64)

declare void @_sym_notify_ret(i64)

declare void @_sym_notify_basic_block(i64)

declare void @__dd4av_main__(i32, i8**)

; Function Attrs: nounwind
define i32 @main(i32 %0, i8** %1) #4 {
entry:
  call void @__dd4av_main__(i32 %0, i8** %1)
  ret i32 0
}

define void @__reset_global_var__() {
reset_entry:
  store i32 0, i32* @irq, align 4
  store i32 0, i32* @global_id, align 4
  store i32 0, i32* @global_dev, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @global_clock, align 4
  store i32 0, i32* @cnt5, align 4
  store i32 0, i32* @cnt6, align 4
  ret void
}

declare void @__dd4av_assert_fail__(i32, i32)

declare void @__schedule__(i32, i32, i32, i32, i8*, i32)

attributes #0 = { noinline nounwind optnone uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { noreturn nounwind "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #3 = { argmemonly nofree nosync nounwind willreturn }
attributes #4 = { nounwind }
attributes #5 = { noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!25, !26, !27}
!llvm.ident = !{!28}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "irq", scope: !2, file: !3, line: 187, type: !8, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "i2c_pca_isa_1.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AS_NI/i2c_pca_isa_1")
!4 = !{}
!5 = !{!6, !0, !9, !11, !13, !15, !17, !19, !21, !23}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression())
!7 = distinct !DIGlobalVariable(name: "global_clock", scope: !2, file: !3, line: 186, type: !8, isLocal: false, isDefinition: true)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "global_id", scope: !2, file: !3, line: 188, type: !8, isLocal: false, isDefinition: true)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "global_dev", scope: !2, file: !3, line: 189, type: !8, isLocal: false, isDefinition: true)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 278, type: !8, isLocal: false, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 278, type: !8, isLocal: false, isDefinition: true)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 278, type: !8, isLocal: false, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "cnt4", scope: !2, file: !3, line: 278, type: !8, isLocal: false, isDefinition: true)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(name: "cnt5", scope: !2, file: !3, line: 278, type: !8, isLocal: false, isDefinition: true)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "cnt6", scope: !2, file: !3, line: 278, type: !8, isLocal: false, isDefinition: true)
!25 = !{i32 7, !"Dwarf Version", i32 4}
!26 = !{i32 2, !"Debug Info Version", i32 3}
!27 = !{i32 1, !"wchar_size", i32 4}
!28 = !{!"clang version 12.0.1"}
!29 = distinct !DISubprogram(name: "task_main", scope: !3, file: !3, line: 282, type: !30, scopeLine: 283, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!30 = !DISubroutineType(types: !31)
!31 = !{null}
!32 = !DILocation(line: 285, column: 13, scope: !29)
!33 = !DILocation(line: 287, column: 13, scope: !29)
!34 = !DILocation(line: 288, column: 17, scope: !29)
!35 = !DILocation(line: 290, column: 7, scope: !36)
!36 = distinct !DILexicalBlock(scope: !29, file: !3, line: 290, column: 7)
!37 = !DILocation(line: 290, column: 18, scope: !36)
!38 = !DILocation(line: 290, column: 7, scope: !29)
!39 = !DILocation(line: 291, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !41, file: !3, line: 291, column: 10)
!41 = distinct !DILexicalBlock(scope: !42, file: !3, line: 291, column: 10)
!42 = distinct !DILexicalBlock(scope: !36, file: !3, line: 290, column: 24)
!43 = !DILocation(line: 293, column: 7, scope: !44)
!44 = distinct !DILexicalBlock(scope: !29, file: !3, line: 293, column: 7)
!45 = !DILocation(line: 293, column: 11, scope: !44)
!46 = !DILocation(line: 293, column: 7, scope: !29)
!47 = !DILocation(line: 294, column: 8, scope: !48)
!48 = distinct !DILexicalBlock(scope: !49, file: !3, line: 294, column: 8)
!49 = distinct !DILexicalBlock(scope: !44, file: !3, line: 293, column: 17)
!50 = !DILocation(line: 294, column: 18, scope: !48)
!51 = !DILocation(line: 294, column: 8, scope: !49)
!52 = !DILocation(line: 295, column: 5, scope: !53)
!53 = distinct !DILexicalBlock(scope: !54, file: !3, line: 295, column: 5)
!54 = distinct !DILexicalBlock(scope: !55, file: !3, line: 295, column: 5)
!55 = distinct !DILexicalBlock(scope: !48, file: !3, line: 294, column: 24)
!56 = !DILocation(line: 297, column: 3, scope: !49)
!57 = !DILocation(line: 306, column: 15, scope: !58, inlinedAt: !59)
!58 = distinct !DISubprogram(name: "pca_isa_exit", scope: !3, file: !3, line: 305, type: !30, scopeLine: 305, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!59 = distinct !DILocation(line: 298, column: 9, scope: !29)
!60 = !DILocation(line: 307, column: 16, scope: !58, inlinedAt: !59)
!61 = !DILocation(line: 299, column: 13, scope: !29)
!62 = !DILocation(line: 315, column: 13, scope: !63, inlinedAt: !66)
!63 = distinct !DISubprogram(name: "req2_isr", scope: !3, file: !3, line: 312, type: !64, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!64 = !DISubroutineType(types: !65)
!65 = !{null, !8}
!66 = distinct !DILocation(line: 301, column: 2, scope: !29)
!67 = !DILocation(line: 317, column: 13, scope: !63, inlinedAt: !66)
!68 = !DILocation(line: 318, column: 14, scope: !63, inlinedAt: !66)
!69 = !DILocation(line: 320, column: 7, scope: !70, inlinedAt: !66)
!70 = distinct !DILexicalBlock(scope: !63, file: !3, line: 320, column: 7)
!71 = !DILocation(line: 320, column: 18, scope: !70, inlinedAt: !66)
!72 = !DILocation(line: 320, column: 7, scope: !63, inlinedAt: !66)
!73 = !DILocation(line: 321, column: 10, scope: !74, inlinedAt: !66)
!74 = distinct !DILexicalBlock(scope: !75, file: !3, line: 321, column: 10)
!75 = distinct !DILexicalBlock(scope: !76, file: !3, line: 321, column: 10)
!76 = distinct !DILexicalBlock(scope: !70, file: !3, line: 320, column: 24)
!77 = !DILocation(line: 323, column: 7, scope: !78, inlinedAt: !66)
!78 = distinct !DILexicalBlock(scope: !63, file: !3, line: 323, column: 7)
!79 = !DILocation(line: 323, column: 11, scope: !78, inlinedAt: !66)
!80 = !DILocation(line: 323, column: 7, scope: !63, inlinedAt: !66)
!81 = !DILocation(line: 324, column: 8, scope: !82, inlinedAt: !66)
!82 = distinct !DILexicalBlock(scope: !83, file: !3, line: 324, column: 8)
!83 = distinct !DILexicalBlock(scope: !78, file: !3, line: 323, column: 17)
!84 = !DILocation(line: 324, column: 18, scope: !82, inlinedAt: !66)
!85 = !DILocation(line: 324, column: 8, scope: !83, inlinedAt: !66)
!86 = !DILocation(line: 325, column: 5, scope: !87, inlinedAt: !66)
!87 = distinct !DILexicalBlock(scope: !88, file: !3, line: 325, column: 5)
!88 = distinct !DILexicalBlock(scope: !89, file: !3, line: 325, column: 5)
!89 = distinct !DILexicalBlock(scope: !82, file: !3, line: 324, column: 24)
!90 = !DILocation(line: 327, column: 3, scope: !83, inlinedAt: !66)
!91 = !DILocation(line: 306, column: 15, scope: !58, inlinedAt: !92)
!92 = distinct !DILocation(line: 328, column: 9, scope: !63, inlinedAt: !66)
!93 = !DILocation(line: 307, column: 16, scope: !58, inlinedAt: !92)
!94 = !DILocation(line: 329, column: 13, scope: !63, inlinedAt: !66)
!95 = !DILocation(line: 331, column: 1, scope: !63, inlinedAt: !66)
!96 = !DILocation(line: 340, column: 13, scope: !97, inlinedAt: !98)
!97 = distinct !DISubprogram(name: "req3_isr", scope: !3, file: !3, line: 337, type: !64, scopeLine: 338, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!98 = distinct !DILocation(line: 302, column: 2, scope: !29)
!99 = !DILocation(line: 342, column: 13, scope: !97, inlinedAt: !98)
!100 = !DILocation(line: 343, column: 14, scope: !97, inlinedAt: !98)
!101 = !DILocation(line: 345, column: 7, scope: !102, inlinedAt: !98)
!102 = distinct !DILexicalBlock(scope: !97, file: !3, line: 345, column: 7)
!103 = !DILocation(line: 345, column: 18, scope: !102, inlinedAt: !98)
!104 = !DILocation(line: 345, column: 7, scope: !97, inlinedAt: !98)
!105 = !DILocation(line: 346, column: 10, scope: !106, inlinedAt: !98)
!106 = distinct !DILexicalBlock(scope: !107, file: !3, line: 346, column: 10)
!107 = distinct !DILexicalBlock(scope: !108, file: !3, line: 346, column: 10)
!108 = distinct !DILexicalBlock(scope: !102, file: !3, line: 345, column: 24)
!109 = !DILocation(line: 348, column: 7, scope: !110, inlinedAt: !98)
!110 = distinct !DILexicalBlock(scope: !97, file: !3, line: 348, column: 7)
!111 = !DILocation(line: 348, column: 11, scope: !110, inlinedAt: !98)
!112 = !DILocation(line: 348, column: 7, scope: !97, inlinedAt: !98)
!113 = !DILocation(line: 349, column: 8, scope: !114, inlinedAt: !98)
!114 = distinct !DILexicalBlock(scope: !115, file: !3, line: 349, column: 8)
!115 = distinct !DILexicalBlock(scope: !110, file: !3, line: 348, column: 17)
!116 = !DILocation(line: 349, column: 18, scope: !114, inlinedAt: !98)
!117 = !DILocation(line: 349, column: 8, scope: !115, inlinedAt: !98)
!118 = !DILocation(line: 350, column: 5, scope: !119, inlinedAt: !98)
!119 = distinct !DILexicalBlock(scope: !120, file: !3, line: 350, column: 5)
!120 = distinct !DILexicalBlock(scope: !121, file: !3, line: 350, column: 5)
!121 = distinct !DILexicalBlock(scope: !114, file: !3, line: 349, column: 24)
!122 = !DILocation(line: 352, column: 3, scope: !115, inlinedAt: !98)
!123 = !DILocation(line: 306, column: 15, scope: !58, inlinedAt: !124)
!124 = distinct !DILocation(line: 353, column: 9, scope: !97, inlinedAt: !98)
!125 = !DILocation(line: 307, column: 16, scope: !58, inlinedAt: !124)
!126 = !DILocation(line: 354, column: 13, scope: !97, inlinedAt: !98)
!127 = !DILocation(line: 356, column: 1, scope: !97, inlinedAt: !98)
!128 = !DILocation(line: 303, column: 1, scope: !29)
!129 = !DILocalVariable(name: "callId", arg: 1, scope: !63, file: !3, line: 312, type: !8)
!130 = !DILocation(line: 312, column: 19, scope: !63)
!131 = !DILocation(line: 315, column: 13, scope: !63)
!132 = !DILocation(line: 317, column: 13, scope: !63)
!133 = !DILocation(line: 318, column: 14, scope: !63)
!134 = !DILocation(line: 320, column: 7, scope: !70)
!135 = !DILocation(line: 320, column: 18, scope: !70)
!136 = !DILocation(line: 320, column: 7, scope: !63)
!137 = !DILocation(line: 321, column: 10, scope: !74)
!138 = !DILocation(line: 323, column: 7, scope: !78)
!139 = !DILocation(line: 323, column: 11, scope: !78)
!140 = !DILocation(line: 323, column: 7, scope: !63)
!141 = !DILocation(line: 324, column: 8, scope: !82)
!142 = !DILocation(line: 324, column: 18, scope: !82)
!143 = !DILocation(line: 324, column: 8, scope: !83)
!144 = !DILocation(line: 325, column: 5, scope: !87)
!145 = !DILocation(line: 327, column: 3, scope: !83)
!146 = !DILocation(line: 328, column: 9, scope: !63)
!147 = !DILocation(line: 329, column: 13, scope: !63)
!148 = !DILocation(line: 331, column: 1, scope: !63)
!149 = !DILocalVariable(name: "callId", arg: 1, scope: !97, file: !3, line: 337, type: !8)
!150 = !DILocation(line: 337, column: 19, scope: !97)
!151 = !DILocation(line: 340, column: 13, scope: !97)
!152 = !DILocation(line: 342, column: 13, scope: !97)
!153 = !DILocation(line: 343, column: 14, scope: !97)
!154 = !DILocation(line: 345, column: 7, scope: !102)
!155 = !DILocation(line: 345, column: 18, scope: !102)
!156 = !DILocation(line: 345, column: 7, scope: !97)
!157 = !DILocation(line: 346, column: 10, scope: !106)
!158 = !DILocation(line: 348, column: 7, scope: !110)
!159 = !DILocation(line: 348, column: 11, scope: !110)
!160 = !DILocation(line: 348, column: 7, scope: !97)
!161 = !DILocation(line: 349, column: 8, scope: !114)
!162 = !DILocation(line: 349, column: 18, scope: !114)
!163 = !DILocation(line: 349, column: 8, scope: !115)
!164 = !DILocation(line: 350, column: 5, scope: !119)
!165 = !DILocation(line: 352, column: 3, scope: !115)
!166 = !DILocation(line: 353, column: 9, scope: !97)
!167 = !DILocation(line: 354, column: 13, scope: !97)
!168 = !DILocation(line: 356, column: 1, scope: !97)
!169 = !DILocation(line: 306, column: 15, scope: !58)
!170 = !DILocation(line: 307, column: 16, scope: !58)
!171 = !DILocation(line: 308, column: 1, scope: !58)
!172 = distinct !DISubprogram(name: "isr1", scope: !3, file: !3, line: 360, type: !30, scopeLine: 361, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!173 = !DILocation(line: 363, column: 13, scope: !172)
!174 = !DILocation(line: 364, column: 13, scope: !172)
!175 = !DILocation(line: 366, column: 1, scope: !172)
!176 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 367, type: !30, scopeLine: 367, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!177 = !DILocation(line: 369, column: 1, scope: !176)
!178 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 370, type: !179, scopeLine: 371, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!179 = !DISubroutineType(types: !180)
!180 = !{!8}
!181 = !DILocation(line: 388, column: 5, scope: !178)
