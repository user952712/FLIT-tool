; ModuleID = 'module_1_logger1.ll'
source_filename = "logger1.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@__CPROVER_thread_priorities = dso_local constant [2 x i32] [i32 5, i32 2], align 4, !dbg !0
@.str = private unnamed_addr constant [20 x i8] c"c::task_communicate\00", align 1
@.str.1 = private unnamed_addr constant [16 x i8] c"c::task_measure\00", align 1
@__CPROVER_threads = dso_local global [2 x i8*] [i8* getelementptr inbounds ([20 x i8], [20 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([16 x i8], [16 x i8]* @.str.1, i32 0, i32 0)], align 16, !dbg !6
@systemState = dso_local global i32 0, align 4, !dbg !38
@numberOfRecords = dso_local global i32 0, align 4, !dbg !14
@intervalCounter = dso_local global i32 0, align 4, !dbg !24
@tickCounter = dso_local global i32 0, align 4, !dbg !26
@startTime = dso_local global i32 0, align 4, !dbg !30
@interval = dso_local global i32 0, align 4, !dbg !28
@.str.2 = private unnamed_addr constant [19 x i8] c"intervalCounter==1\00", align 1
@.str.3 = private unnamed_addr constant [10 x i8] c"logger1.c\00", align 1
@__PRETTY_FUNCTION__.task_main = private unnamed_addr constant [17 x i8] c"void task_main()\00", align 1
@records = dso_local global i32 0, align 4, !dbg !17
@cnt1 = dso_local global i32 0, align 4, !dbg !42
@cmd = dso_local global i32 0, align 4, !dbg !34
@rspStatus = dso_local global i32 0, align 4, !dbg !40
@decodingStatus = dso_local global i32 0, align 4, !dbg !32
@sendit = dso_local global i32 0, align 4, !dbg !36
@.str.4 = private unnamed_addr constant [2 x i8] c"0\00", align 1
@__PRETTY_FUNCTION__.isr1 = private unnamed_addr constant [12 x i8] c"void isr1()\00", align 1
@msgBuffer = dso_local global [64 x i32] zeroinitializer, align 16, !dbg !19
@cnt2 = dso_local global i32 0, align 4, !dbg !44
@cnt3 = dso_local global i32 0, align 4, !dbg !46
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [2 x void ()*] [void ()* @isr1, void ()* @task_main]
@__thread_functions__ = constant void ()** getelementptr inbounds ([2 x void ()*], [2 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 2
@__thread_priorities_internal_array = private constant [2 x i32] [i32 1, i32 0]
@__thread_priorities__ = constant i32* getelementptr inbounds ([2 x i32], [2 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stop() #0 !dbg !54 {
entry:
  store i32 0, i32* @systemState, align 4, !dbg !57
  ret void, !dbg !58
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @start(i32 %_startTime, i32 %_interval) #0 !dbg !59 {
entry:
  %_startTime.addr = alloca i32, align 4
  %_interval.addr = alloca i32, align 4
  store i32 %_startTime, i32* %_startTime.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %_startTime.addr, metadata !62, metadata !DIExpression()), !dbg !63
  store i32 %_interval, i32* %_interval.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %_interval.addr, metadata !64, metadata !DIExpression()), !dbg !65
  %0 = load i32, i32* @numberOfRecords, align 4, !dbg !66
  %add = add nsw i32 %0, 1, !dbg !68
  %cmp = icmp sge i32 %add, 64, !dbg !69
  br i1 %cmp, label %if.then, label %if.end, !dbg !70

if.then:                                          ; preds = %entry
  store i32 0, i32* @systemState, align 4, !dbg !71
  br label %if.end, !dbg !73

if.end:                                           ; preds = %if.then, %entry
  store i32 0, i32* @intervalCounter, align 4, !dbg !74
  store i32 0, i32* @tickCounter, align 4, !dbg !75
  store i32 0, i32* @numberOfRecords, align 4, !dbg !76
  %1 = load i32, i32* %_startTime.addr, align 4, !dbg !77
  store i32 %1, i32* @startTime, align 4, !dbg !78
  %2 = load i32, i32* %_interval.addr, align 4, !dbg !79
  store i32 %2, i32* @interval, align 4, !dbg !80
  store i32 1, i32* @systemState, align 4, !dbg !81
  ret void, !dbg !82
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_main() #0 !dbg !83 {
entry:
  call void @_sym_notify_basic_block(i64 105435792)
  %tmp_tickCounter = alloca i32, align 4
  %tmp_interval = alloca i32, align 4
  %value = alloca i32, align 4
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i1 true), !dbg !84
  %1 = load i32, i32* @tickCounter, align 4, !dbg !84
  %2 = icmp eq i8* null, %0, !dbg !84
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !84

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !84
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !84
  br label %entry.split.split, !dbg !84

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !84
  %inc = add nsw i32 %1, 1, !dbg !84
  call void @_sym_write_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i8* %5, i1 true), !dbg !84
  store i32 %inc, i32* @tickCounter, align 4, !dbg !84
  %6 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i1 true), !dbg !85
  %7 = load i32, i32* @tickCounter, align 4, !dbg !85
  %8 = ptrtoint i32* %tmp_tickCounter to i64, !dbg !86
  call void @_sym_write_memory(i64 %8, i64 4, i8* %6, i1 true), !dbg !86
  store i32 %7, i32* %tmp_tickCounter, align 4, !dbg !86
  %9 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @interval to i64), i64 4, i1 true), !dbg !87
  %10 = load i32, i32* @interval, align 4, !dbg !87
  %11 = ptrtoint i32* %tmp_interval to i64, !dbg !88
  call void @_sym_write_memory(i64 %11, i64 4, i8* %9, i1 true), !dbg !88
  store i32 %10, i32* %tmp_interval, align 4, !dbg !88
  %12 = ptrtoint i32* %value to i64, !dbg !89
  call void @_sym_write_memory(i64 %12, i64 4, i8* null, i1 true), !dbg !89
  store i32 1, i32* %value, align 4, !dbg !89
  call void @_sym_write_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i8* null, i1 true), !dbg !90
  store i32 0, i32* @tickCounter, align 4, !dbg !90
  %13 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @intervalCounter to i64), i64 4, i1 true), !dbg !91
  %14 = load i32, i32* @intervalCounter, align 4, !dbg !91
  %15 = icmp eq i8* null, %13, !dbg !91
  br i1 %15, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !91

entry.split.split.split:                          ; preds = %entry.split.split
  %16 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !91
  %17 = call i8* @_sym_build_add(i8* %13, i8* %16), !dbg !91
  br label %entry.split.split.split.split, !dbg !91

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %18 = phi i8* [ null, %entry.split.split ], [ %17, %entry.split.split.split ], !dbg !91
  %inc1 = add nsw i32 %14, 1, !dbg !91
  call void @_sym_write_memory(i64 ptrtoint (i32* @intervalCounter to i64), i64 4, i8* %18, i1 true), !dbg !91
  store i32 %inc1, i32* @intervalCounter, align 4, !dbg !91
  %19 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @intervalCounter to i64), i64 4, i1 true), !dbg !92
  %20 = load i32, i32* @intervalCounter, align 4, !dbg !92
  %21 = icmp eq i8* null, %19, !dbg !92
  br i1 %21, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !92

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  %22 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !92
  %23 = call i8* @_sym_build_equal(i8* %19, i8* %22), !dbg !92
  br label %entry.split.split.split.split.split.split, !dbg !92

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  %24 = phi i8* [ null, %entry.split.split.split.split ], [ %23, %entry.split.split.split.split.split ], !dbg !92
  %cmp = icmp eq i32 %20, 1, !dbg !92
  %25 = icmp eq i8* null, %24, !dbg !95
  br i1 %25, label %entry.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split, !dbg !95

entry.split.split.split.split.split.split.split:  ; preds = %entry.split.split.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %24, i1 %cmp, i64 105443840, i32 0, i32 1, i32 89), !dbg !95
  br label %entry.split.split.split.split.split.split.split.split, !dbg !95

entry.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split
  br i1 %cmp, label %if.then, label %if.else, !dbg !95

if.then:                                          ; preds = %entry.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 105436464), !dbg !95
  br label %if.end, !dbg !95

if.else:                                          ; preds = %entry.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 105436544), !dbg !92
  call void @_sym_notify_call(i64 105411824), !dbg !92
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !92
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !92
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !92
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !92
  call void @__dd4av_assert_fail__(i32 89, i32 1), !dbg !92
  call void @_sym_notify_ret(i64 105411824), !dbg !92
  unreachable, !dbg !92

if.end:                                           ; preds = %if.then
  call void @_sym_notify_basic_block(i64 105436624), !dbg !96
  %26 = ptrtoint i32* %value to i64, !dbg !96
  %27 = call i8* @_sym_read_memory(i64 %26, i64 4, i1 true), !dbg !96
  %28 = load i32, i32* %value, align 4, !dbg !96
  call void @_sym_write_memory(i64 ptrtoint (i32* @records to i64), i64 4, i8* %27, i1 true), !dbg !97
  store i32 %28, i32* @records, align 4, !dbg !97
  %29 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i1 true), !dbg !98
  %30 = load i32, i32* @numberOfRecords, align 4, !dbg !98
  %31 = icmp eq i8* null, %29, !dbg !98
  br i1 %31, label %if.end.split.split, label %if.end.split, !dbg !98

if.end.split:                                     ; preds = %if.end
  %32 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !98
  %33 = call i8* @_sym_build_add(i8* %29, i8* %32), !dbg !98
  br label %if.end.split.split, !dbg !98

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %34 = phi i8* [ null, %if.end ], [ %33, %if.end.split ], !dbg !98
  %inc2 = add nsw i32 %30, 1, !dbg !98
  call void @_sym_write_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i8* %34, i1 true), !dbg !98
  store i32 %inc2, i32* @numberOfRecords, align 4, !dbg !98
  %35 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !99
  %36 = load i32, i32* @cnt1, align 4, !dbg !99
  %37 = icmp eq i8* null, %35, !dbg !99
  br i1 %37, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !99

if.end.split.split.split:                         ; preds = %if.end.split.split
  %38 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !99
  %39 = call i8* @_sym_build_add(i8* %35, i8* %38), !dbg !99
  br label %if.end.split.split.split.split, !dbg !99

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  %40 = phi i8* [ null, %if.end.split.split ], [ %39, %if.end.split.split.split ], !dbg !99
  %inc3 = add nsw i32 %36, 1, !dbg !99
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %40, i1 true), !dbg !99
  store i32 %inc3, i32* @cnt1, align 4, !dbg !99
  ret void, !dbg !100
}

; Function Attrs: noreturn nounwind
declare dso_local void @__assert_fail(i8*, i8*, i32, i8*) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr1() #0 !dbg !101 {
entry:
  call void @_sym_notify_basic_block(i64 105445456)
  %_startTime = alloca i32, align 4
  %_interval = alloca i32, align 4
  %tmp_num = alloca i32, align 4
  %0 = ptrtoint i32* %_startTime to i64, !dbg !102
  call void @_sym_write_memory(i64 %0, i64 4, i8* null, i1 true), !dbg !102
  store i32 1, i32* %_startTime, align 4, !dbg !102
  %1 = ptrtoint i32* %_interval to i64, !dbg !103
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true), !dbg !103
  store i32 1, i32* %_interval, align 4, !dbg !103
  call void @_sym_write_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i8* null, i1 true), !dbg !104
  store i32 0, i32* @cmd, align 4, !dbg !104
  call void @_sym_write_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i8* null, i1 true), !dbg !105
  store i32 1, i32* @rspStatus, align 4, !dbg !105
  call void @_sym_write_memory(i64 ptrtoint (i32* @decodingStatus to i64), i64 4, i8* null, i1 true), !dbg !106
  store i32 0, i32* @decodingStatus, align 4, !dbg !106
  %2 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !107
  %3 = load i32, i32* @cmd, align 4, !dbg !107
  %4 = icmp eq i8* null, %2, !dbg !109
  br i1 %4, label %entry.split.split, label %entry.split, !dbg !109

entry.split:                                      ; preds = %entry
  %5 = call i8* @_sym_build_integer(i64 2, i8 32), !dbg !109
  %6 = call i8* @_sym_build_equal(i8* %2, i8* %5), !dbg !109
  br label %entry.split.split, !dbg !109

entry.split.split:                                ; preds = %entry.split, %entry
  %7 = phi i8* [ null, %entry ], [ %6, %entry.split ], !dbg !109
  %cmp = icmp eq i32 %3, 2, !dbg !109
  %8 = icmp eq i8* null, %7, !dbg !110
  br i1 %8, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !110

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %7, i1 %cmp, i64 105455552, i32 1, i32 0, i32 113), !dbg !110
  br label %entry.split.split.split.split, !dbg !110

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !110

lor.lhs.false:                                    ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 105448480), !dbg !111
  %9 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !111
  %10 = load i32, i32* @cmd, align 4, !dbg !111
  %11 = icmp eq i8* null, %9, !dbg !112
  br i1 %11, label %lor.lhs.false.split.split, label %lor.lhs.false.split, !dbg !112

lor.lhs.false.split:                              ; preds = %lor.lhs.false
  %12 = call i8* @_sym_build_integer(i64 3, i8 32), !dbg !112
  %13 = call i8* @_sym_build_equal(i8* %9, i8* %12), !dbg !112
  br label %lor.lhs.false.split.split, !dbg !112

lor.lhs.false.split.split:                        ; preds = %lor.lhs.false.split, %lor.lhs.false
  %14 = phi i8* [ null, %lor.lhs.false ], [ %13, %lor.lhs.false.split ], !dbg !112
  %cmp1 = icmp eq i32 %10, 3, !dbg !112
  %15 = icmp eq i8* null, %14, !dbg !113
  br i1 %15, label %lor.lhs.false.split.split.split.split, label %lor.lhs.false.split.split.split, !dbg !113

lor.lhs.false.split.split.split:                  ; preds = %lor.lhs.false.split.split
  call void @_sym_push_path_constraint_schedule(i8* %14, i1 %cmp1, i64 105456128, i32 2, i32 0, i32 113), !dbg !113
  br label %lor.lhs.false.split.split.split.split, !dbg !113

lor.lhs.false.split.split.split.split:            ; preds = %lor.lhs.false.split.split.split, %lor.lhs.false.split.split
  br i1 %cmp1, label %if.then, label %lor.lhs.false2, !dbg !113

lor.lhs.false2:                                   ; preds = %lor.lhs.false.split.split.split.split
  call void @_sym_notify_basic_block(i64 105448560), !dbg !114
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !114
  %17 = load i32, i32* @cmd, align 4, !dbg !114
  %18 = icmp eq i8* null, %16, !dbg !115
  br i1 %18, label %lor.lhs.false2.split.split, label %lor.lhs.false2.split, !dbg !115

lor.lhs.false2.split:                             ; preds = %lor.lhs.false2
  %19 = call i8* @_sym_build_integer(i64 4, i8 32), !dbg !115
  %20 = call i8* @_sym_build_equal(i8* %16, i8* %19), !dbg !115
  br label %lor.lhs.false2.split.split, !dbg !115

lor.lhs.false2.split.split:                       ; preds = %lor.lhs.false2.split, %lor.lhs.false2
  %21 = phi i8* [ null, %lor.lhs.false2 ], [ %20, %lor.lhs.false2.split ], !dbg !115
  %cmp3 = icmp eq i32 %17, 4, !dbg !115
  %22 = icmp eq i8* null, %21, !dbg !116
  br i1 %22, label %lor.lhs.false2.split.split.split.split, label %lor.lhs.false2.split.split.split, !dbg !116

lor.lhs.false2.split.split.split:                 ; preds = %lor.lhs.false2.split.split
  call void @_sym_push_path_constraint_schedule(i8* %21, i1 %cmp3, i64 105456704, i32 3, i32 0, i32 114), !dbg !116
  br label %lor.lhs.false2.split.split.split.split, !dbg !116

lor.lhs.false2.split.split.split.split:           ; preds = %lor.lhs.false2.split.split.split, %lor.lhs.false2.split.split
  br i1 %cmp3, label %if.then, label %lor.lhs.false4, !dbg !116

lor.lhs.false4:                                   ; preds = %lor.lhs.false2.split.split.split.split
  call void @_sym_notify_basic_block(i64 105448640), !dbg !117
  %23 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !117
  %24 = load i32, i32* @cmd, align 4, !dbg !117
  %25 = icmp eq i8* null, %23, !dbg !118
  br i1 %25, label %lor.lhs.false4.split.split, label %lor.lhs.false4.split, !dbg !118

lor.lhs.false4.split:                             ; preds = %lor.lhs.false4
  %26 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !118
  %27 = call i8* @_sym_build_equal(i8* %23, i8* %26), !dbg !118
  br label %lor.lhs.false4.split.split, !dbg !118

lor.lhs.false4.split.split:                       ; preds = %lor.lhs.false4.split, %lor.lhs.false4
  %28 = phi i8* [ null, %lor.lhs.false4 ], [ %27, %lor.lhs.false4.split ], !dbg !118
  %cmp5 = icmp eq i32 %24, 1, !dbg !118
  %29 = icmp eq i8* null, %28, !dbg !119
  br i1 %29, label %lor.lhs.false4.split.split.split.split, label %lor.lhs.false4.split.split.split, !dbg !119

lor.lhs.false4.split.split.split:                 ; preds = %lor.lhs.false4.split.split
  call void @_sym_push_path_constraint_schedule(i8* %28, i1 %cmp5, i64 105457280, i32 4, i32 0, i32 113), !dbg !119
  br label %lor.lhs.false4.split.split.split.split, !dbg !119

lor.lhs.false4.split.split.split.split:           ; preds = %lor.lhs.false4.split.split.split, %lor.lhs.false4.split.split
  br i1 %cmp5, label %if.then, label %if.end, !dbg !119

if.then:                                          ; preds = %lor.lhs.false4.split.split.split.split, %lor.lhs.false2.split.split.split.split, %lor.lhs.false.split.split.split.split, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 105448720), !dbg !120
  call void @_sym_write_memory(i64 ptrtoint (i32* @decodingStatus to i64), i64 4, i8* null, i1 true), !dbg !120
  store i32 1, i32* @decodingStatus, align 4, !dbg !120
  br label %if.end, !dbg !122

if.end:                                           ; preds = %if.then, %lor.lhs.false4.split.split.split.split
  call void @_sym_notify_basic_block(i64 105448800), !dbg !123
  %30 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i1 true), !dbg !123
  %31 = load i32, i32* @rspStatus, align 4, !dbg !123
  %32 = icmp eq i8* null, %30, !dbg !125
  br i1 %32, label %if.end.split.split, label %if.end.split, !dbg !125

if.end.split:                                     ; preds = %if.end
  %33 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !125
  %34 = call i8* @_sym_build_equal(i8* %30, i8* %33), !dbg !125
  br label %if.end.split.split, !dbg !125

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %35 = phi i8* [ null, %if.end ], [ %34, %if.end.split ], !dbg !125
  %cmp6 = icmp eq i32 %31, 1, !dbg !125
  %36 = icmp eq i8* null, %35, !dbg !126
  br i1 %36, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !126

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %35, i1 %cmp6, i64 105458208, i32 5, i32 0, i32 118), !dbg !126
  br label %if.end.split.split.split.split, !dbg !126

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp6, label %if.then7, label %if.end33, !dbg !126

if.then7:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 105448880), !dbg !127
  %37 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !127
  %38 = load i32, i32* @cmd, align 4, !dbg !127
  %39 = icmp eq i8* null, %37, !dbg !130
  br i1 %39, label %if.then7.split.split, label %if.then7.split, !dbg !130

if.then7.split:                                   ; preds = %if.then7
  %40 = call i8* @_sym_build_integer(i64 2, i8 32), !dbg !130
  %41 = call i8* @_sym_build_equal(i8* %37, i8* %40), !dbg !130
  br label %if.then7.split.split, !dbg !130

if.then7.split.split:                             ; preds = %if.then7.split, %if.then7
  %42 = phi i8* [ null, %if.then7 ], [ %41, %if.then7.split ], !dbg !130
  %cmp8 = icmp eq i32 %38, 2, !dbg !130
  %43 = icmp eq i8* null, %42, !dbg !131
  br i1 %43, label %if.then7.split.split.split.split, label %if.then7.split.split.split, !dbg !131

if.then7.split.split.split:                       ; preds = %if.then7.split.split
  call void @_sym_push_path_constraint_schedule(i8* %42, i1 %cmp8, i64 105458784, i32 6, i32 0, i32 119), !dbg !131
  br label %if.then7.split.split.split.split, !dbg !131

if.then7.split.split.split.split:                 ; preds = %if.then7.split.split.split, %if.then7.split.split
  br i1 %cmp8, label %if.then9, label %if.end13, !dbg !131

if.then9:                                         ; preds = %if.then7.split.split.split.split
  call void @_sym_notify_basic_block(i64 105448960), !dbg !132
  %44 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i1 true), !dbg !132
  %45 = load i32, i32* @systemState, align 4, !dbg !132
  %46 = icmp eq i8* null, %44, !dbg !135
  br i1 %46, label %if.then9.split.split, label %if.then9.split, !dbg !135

if.then9.split:                                   ; preds = %if.then9
  %47 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !135
  %48 = call i8* @_sym_build_not_equal(i8* %44, i8* %47), !dbg !135
  br label %if.then9.split.split, !dbg !135

if.then9.split.split:                             ; preds = %if.then9.split, %if.then9
  %49 = phi i8* [ null, %if.then9 ], [ %48, %if.then9.split ], !dbg !135
  %cmp10 = icmp ne i32 %45, 1, !dbg !135
  %50 = icmp eq i8* null, %49, !dbg !136
  br i1 %50, label %if.then9.split.split.split.split, label %if.then9.split.split.split, !dbg !136

if.then9.split.split.split:                       ; preds = %if.then9.split.split
  call void @_sym_push_path_constraint_schedule(i8* %49, i1 %cmp10, i64 105459360, i32 7, i32 0, i32 120), !dbg !136
  br label %if.then9.split.split.split.split, !dbg !136

if.then9.split.split.split.split:                 ; preds = %if.then9.split.split.split, %if.then9.split.split
  br i1 %cmp10, label %if.then11, label %if.else, !dbg !136

if.then11:                                        ; preds = %if.then9.split.split.split.split
  call void @_sym_notify_basic_block(i64 105449040), !dbg !137
  call void @_sym_write_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i8* null, i1 true), !dbg !137
  store i32 0, i32* @rspStatus, align 4, !dbg !137
  br label %if.end12, !dbg !139

if.else:                                          ; preds = %if.then9.split.split.split.split
  call void @_sym_notify_basic_block(i64 105449120), !dbg !140
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !140
  store i32 0, i32* @systemState, align 4, !dbg !140
  br label %if.end12

if.end12:                                         ; preds = %if.else, %if.then11
  call void @_sym_notify_basic_block(i64 105449200), !dbg !142
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !142
  store i32 1, i32* @sendit, align 4, !dbg !142
  br label %if.end13, !dbg !143

if.end13:                                         ; preds = %if.end12, %if.then7.split.split.split.split
  call void @_sym_notify_basic_block(i64 105449280), !dbg !144
  %51 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !144
  %52 = load i32, i32* @cmd, align 4, !dbg !144
  %53 = icmp eq i8* null, %51, !dbg !146
  br i1 %53, label %if.end13.split.split, label %if.end13.split, !dbg !146

if.end13.split:                                   ; preds = %if.end13
  %54 = call i8* @_sym_build_integer(i64 3, i8 32), !dbg !146
  %55 = call i8* @_sym_build_equal(i8* %51, i8* %54), !dbg !146
  br label %if.end13.split.split, !dbg !146

if.end13.split.split:                             ; preds = %if.end13.split, %if.end13
  %56 = phi i8* [ null, %if.end13 ], [ %55, %if.end13.split ], !dbg !146
  %cmp14 = icmp eq i32 %52, 3, !dbg !146
  %57 = icmp eq i8* null, %56, !dbg !147
  br i1 %57, label %if.end13.split.split.split.split, label %if.end13.split.split.split, !dbg !147

if.end13.split.split.split:                       ; preds = %if.end13.split.split
  call void @_sym_push_path_constraint_schedule(i8* %56, i1 %cmp14, i64 105460944, i32 8, i32 0, i32 129), !dbg !147
  br label %if.end13.split.split.split.split, !dbg !147

if.end13.split.split.split.split:                 ; preds = %if.end13.split.split.split, %if.end13.split.split
  br i1 %cmp14, label %if.then15, label %if.end16, !dbg !147

if.then15:                                        ; preds = %if.end13.split.split.split.split
  call void @_sym_notify_basic_block(i64 105449360), !dbg !148
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !148
  store i32 1, i32* @sendit, align 4, !dbg !148
  br label %if.end16, !dbg !150

if.end16:                                         ; preds = %if.then15, %if.end13.split.split.split.split
  call void @_sym_notify_basic_block(i64 105449440), !dbg !151
  %58 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !151
  %59 = load i32, i32* @cmd, align 4, !dbg !151
  %60 = icmp eq i8* null, %58, !dbg !153
  br i1 %60, label %if.end16.split.split, label %if.end16.split, !dbg !153

if.end16.split:                                   ; preds = %if.end16
  %61 = call i8* @_sym_build_integer(i64 4, i8 32), !dbg !153
  %62 = call i8* @_sym_build_equal(i8* %58, i8* %61), !dbg !153
  br label %if.end16.split.split, !dbg !153

if.end16.split.split:                             ; preds = %if.end16.split, %if.end16
  %63 = phi i8* [ null, %if.end16 ], [ %62, %if.end16.split ], !dbg !153
  %cmp17 = icmp eq i32 %59, 4, !dbg !153
  %64 = icmp eq i8* null, %63, !dbg !154
  br i1 %64, label %if.end16.split.split.split.split, label %if.end16.split.split.split, !dbg !154

if.end16.split.split.split:                       ; preds = %if.end16.split.split
  call void @_sym_push_path_constraint_schedule(i8* %63, i1 %cmp17, i64 105461872, i32 9, i32 0, i32 133), !dbg !154
  br label %if.end16.split.split.split.split, !dbg !154

if.end16.split.split.split.split:                 ; preds = %if.end16.split.split.split, %if.end16.split.split
  br i1 %cmp17, label %if.then18, label %if.end19, !dbg !154

if.then18:                                        ; preds = %if.end16.split.split.split.split
  call void @_sym_notify_basic_block(i64 105449520), !dbg !155
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !155
  store i32 1, i32* @sendit, align 4, !dbg !155
  br label %if.end19, !dbg !157

if.end19:                                         ; preds = %if.then18, %if.end16.split.split.split.split
  call void @_sym_notify_basic_block(i64 105449600), !dbg !158
  %65 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !158
  %66 = load i32, i32* @cmd, align 4, !dbg !158
  %67 = icmp eq i8* null, %65, !dbg !160
  br i1 %67, label %if.end19.split.split, label %if.end19.split, !dbg !160

if.end19.split:                                   ; preds = %if.end19
  %68 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !160
  %69 = call i8* @_sym_build_equal(i8* %65, i8* %68), !dbg !160
  br label %if.end19.split.split, !dbg !160

if.end19.split.split:                             ; preds = %if.end19.split, %if.end19
  %70 = phi i8* [ null, %if.end19 ], [ %69, %if.end19.split ], !dbg !160
  %cmp20 = icmp eq i32 %66, 0, !dbg !160
  %71 = icmp eq i8* null, %70, !dbg !161
  br i1 %71, label %if.end19.split.split.split.split, label %if.end19.split.split.split, !dbg !161

if.end19.split.split.split:                       ; preds = %if.end19.split.split
  call void @_sym_push_path_constraint_schedule(i8* %70, i1 %cmp20, i64 105462800, i32 10, i32 0, i32 137), !dbg !161
  br label %if.end19.split.split.split.split, !dbg !161

if.end19.split.split.split.split:                 ; preds = %if.end19.split.split.split, %if.end19.split.split
  br i1 %cmp20, label %if.then21, label %if.end32, !dbg !161

if.then21:                                        ; preds = %if.end19.split.split.split.split
  call void @_sym_notify_basic_block(i64 105449680), !dbg !162
  %72 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i1 true), !dbg !162
  %73 = load i32, i32* @systemState, align 4, !dbg !162
  %74 = icmp eq i8* null, %72, !dbg !165
  br i1 %74, label %if.then21.split.split, label %if.then21.split, !dbg !165

if.then21.split:                                  ; preds = %if.then21
  %75 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !165
  %76 = call i8* @_sym_build_not_equal(i8* %72, i8* %75), !dbg !165
  br label %if.then21.split.split, !dbg !165

if.then21.split.split:                            ; preds = %if.then21.split, %if.then21
  %77 = phi i8* [ null, %if.then21 ], [ %76, %if.then21.split ], !dbg !165
  %cmp22 = icmp ne i32 %73, 0, !dbg !165
  %78 = icmp eq i8* null, %77, !dbg !166
  br i1 %78, label %if.then21.split.split.split.split, label %if.then21.split.split.split, !dbg !166

if.then21.split.split.split:                      ; preds = %if.then21.split.split
  call void @_sym_push_path_constraint_schedule(i8* %77, i1 %cmp22, i64 105463376, i32 11, i32 0, i32 138), !dbg !166
  br label %if.then21.split.split.split.split, !dbg !166

if.then21.split.split.split.split:                ; preds = %if.then21.split.split.split, %if.then21.split.split
  br i1 %cmp22, label %if.then23, label %if.else24, !dbg !166

if.then23:                                        ; preds = %if.then21.split.split.split.split
  call void @_sym_notify_basic_block(i64 105449760), !dbg !167
  call void @_sym_write_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i8* null, i1 true), !dbg !167
  store i32 0, i32* @rspStatus, align 4, !dbg !167
  br label %if.end31, !dbg !169

if.else24:                                        ; preds = %if.then21.split.split.split.split
  call void @_sym_notify_basic_block(i64 105449840), !dbg !170
  %79 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i1 true), !dbg !170
  %80 = load i32, i32* @numberOfRecords, align 4, !dbg !170
  %81 = icmp eq i8* null, %79, !dbg !172
  br i1 %81, label %if.else24.split.split, label %if.else24.split, !dbg !172

if.else24.split:                                  ; preds = %if.else24
  %82 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !172
  %83 = call i8* @_sym_build_add(i8* %79, i8* %82), !dbg !172
  br label %if.else24.split.split, !dbg !172

if.else24.split.split:                            ; preds = %if.else24.split, %if.else24
  %84 = phi i8* [ null, %if.else24 ], [ %83, %if.else24.split ], !dbg !172
  %add = add nsw i32 %80, 1, !dbg !172
  %85 = ptrtoint i32* %tmp_num to i64, !dbg !173
  call void @_sym_write_memory(i64 %85, i64 4, i8* %84, i1 true), !dbg !173
  store i32 %add, i32* %tmp_num, align 4, !dbg !173
  %86 = ptrtoint i32* %tmp_num to i64, !dbg !174
  %87 = call i8* @_sym_read_memory(i64 %86, i64 4, i1 true), !dbg !174
  %88 = load i32, i32* %tmp_num, align 4, !dbg !174
  %89 = icmp eq i8* null, %87, !dbg !176
  br i1 %89, label %if.else24.split.split.split.split, label %if.else24.split.split.split, !dbg !176

if.else24.split.split.split:                      ; preds = %if.else24.split.split
  %90 = call i8* @_sym_build_integer(i64 64, i8 32), !dbg !176
  %91 = call i8* @_sym_build_signed_greater_equal(i8* %87, i8* %90), !dbg !176
  br label %if.else24.split.split.split.split, !dbg !176

if.else24.split.split.split.split:                ; preds = %if.else24.split.split.split, %if.else24.split.split
  %92 = phi i8* [ null, %if.else24.split.split ], [ %91, %if.else24.split.split.split ], !dbg !176
  %cmp25 = icmp sge i32 %88, 64, !dbg !176
  %93 = icmp eq i8* null, %92, !dbg !177
  br i1 %93, label %if.else24.split.split.split.split.split.split, label %if.else24.split.split.split.split.split, !dbg !177

if.else24.split.split.split.split.split:          ; preds = %if.else24.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %92, i1 %cmp25, i64 105465168, i32 12, i32 0, i32 142), !dbg !177
  br label %if.else24.split.split.split.split.split.split, !dbg !177

if.else24.split.split.split.split.split.split:    ; preds = %if.else24.split.split.split.split.split, %if.else24.split.split.split.split
  br i1 %cmp25, label %if.then26, label %if.end27, !dbg !177

if.then26:                                        ; preds = %if.else24.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 105449920), !dbg !178
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !178
  store i32 0, i32* @systemState, align 4, !dbg !178
  br label %if.end27, !dbg !180

if.end27:                                         ; preds = %if.then26, %if.else24.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 105450000), !dbg !181
  call void @_sym_write_memory(i64 ptrtoint (i32* @intervalCounter to i64), i64 4, i8* null, i1 true), !dbg !181
  store i32 0, i32* @intervalCounter, align 4, !dbg !181
  call void @_sym_write_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i8* null, i1 true), !dbg !182
  store i32 0, i32* @tickCounter, align 4, !dbg !182
  call void @_sym_write_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i8* null, i1 true), !dbg !183
  store i32 0, i32* @numberOfRecords, align 4, !dbg !183
  %94 = ptrtoint i32* %_startTime to i64, !dbg !184
  %95 = call i8* @_sym_read_memory(i64 %94, i64 4, i1 true), !dbg !184
  %96 = load i32, i32* %_startTime, align 4, !dbg !184
  call void @_sym_write_memory(i64 ptrtoint (i32* @startTime to i64), i64 4, i8* %95, i1 true), !dbg !185
  store i32 %96, i32* @startTime, align 4, !dbg !185
  %97 = ptrtoint i32* %_interval to i64, !dbg !186
  %98 = call i8* @_sym_read_memory(i64 %97, i64 4, i1 true), !dbg !186
  %99 = load i32, i32* %_interval, align 4, !dbg !186
  call void @_sym_write_memory(i64 ptrtoint (i32* @interval to i64), i64 4, i8* %98, i1 true), !dbg !187
  store i32 %99, i32* @interval, align 4, !dbg !187
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !188
  store i32 1, i32* @systemState, align 4, !dbg !188
  %100 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i1 true), !dbg !189
  %101 = load i32, i32* @numberOfRecords, align 4, !dbg !189
  %102 = icmp eq i8* null, %100, !dbg !191
  br i1 %102, label %if.end27.split.split, label %if.end27.split, !dbg !191

if.end27.split:                                   ; preds = %if.end27
  %103 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !191
  %104 = call i8* @_sym_build_not_equal(i8* %100, i8* %103), !dbg !191
  br label %if.end27.split.split, !dbg !191

if.end27.split.split:                             ; preds = %if.end27.split, %if.end27
  %105 = phi i8* [ null, %if.end27 ], [ %104, %if.end27.split ], !dbg !191
  %cmp28 = icmp ne i32 %101, 0, !dbg !191
  %106 = icmp eq i8* null, %105, !dbg !192
  br i1 %106, label %if.end27.split.split.split.split, label %if.end27.split.split.split, !dbg !192

if.end27.split.split.split:                       ; preds = %if.end27.split.split
  call void @_sym_push_path_constraint_schedule(i8* %105, i1 %cmp28, i64 105470672, i32 13, i32 0, i32 152), !dbg !192
  br label %if.end27.split.split.split.split, !dbg !192

if.end27.split.split.split.split:                 ; preds = %if.end27.split.split.split, %if.end27.split.split
  br i1 %cmp28, label %if.then29, label %if.end30, !dbg !192

if.then29:                                        ; preds = %if.end27.split.split.split.split
  call void @_sym_notify_basic_block(i64 105450080), !dbg !193
  call void @_sym_notify_call(i64 105470960), !dbg !193
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !193
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !193
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !193
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !193
  call void @__dd4av_assert_fail__(i32 153, i32 0), !dbg !193
  call void @_sym_notify_ret(i64 105470960), !dbg !193
  unreachable, !dbg !193

if.end30:                                         ; preds = %if.end27.split.split.split.split
  call void @_sym_notify_basic_block(i64 105450160), !dbg !197
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !197
  store i32 1, i32* @sendit, align 4, !dbg !197
  br label %if.end31

if.end31:                                         ; preds = %if.end30, %if.then23
  call void @_sym_notify_basic_block(i64 105450240), !dbg !198
  br label %if.end32, !dbg !198

if.end32:                                         ; preds = %if.end31, %if.end19.split.split.split.split
  call void @_sym_notify_basic_block(i64 105450320), !dbg !199
  br label %if.end33, !dbg !199

if.end33:                                         ; preds = %if.end32, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 105450400), !dbg !200
  ret void, !dbg !200
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !201 {
entry:
  call void @_sym_notify_basic_block(i64 105471856), !dbg !202
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !202
  store i32 0, i32* @systemState, align 4, !dbg !202
  ret void, !dbg !203
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !204 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 0, i32* @systemState, align 4, !dbg !207
  ret i32 0, !dbg !208
}

declare void @_sym_initialize()

define internal void @__sym_ctor() {
  call void @_sym_initialize()
  ret void
}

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
define i32 @main(i32 %0, i8** %1) #3 {
entry:
  call void @__dd4av_main__(i32 %0, i8** %1)
  ret i32 0
}

define void @__reset_global_var__() {
reset_entry:
  store [2 x i8*] [i8* getelementptr inbounds ([20 x i8], [20 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([16 x i8], [16 x i8]* @.str.1, i32 0, i32 0)], [2 x i8*]* @__CPROVER_threads, align 8
  store i32 0, i32* @systemState, align 4
  store i32 0, i32* @numberOfRecords, align 4
  store i32 0, i32* @intervalCounter, align 4
  store i32 0, i32* @tickCounter, align 4
  store i32 0, i32* @startTime, align 4
  store i32 0, i32* @interval, align 4
  store i32 0, i32* @records, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cmd, align 4
  store i32 0, i32* @rspStatus, align 4
  store i32 0, i32* @decodingStatus, align 4
  store i32 0, i32* @sendit, align 4
  store [64 x i32] zeroinitializer, [64 x i32]* @msgBuffer, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt3, align 4
  ret void
}

declare void @__dd4av_assert_fail__(i32, i32)

attributes #0 = { noinline nounwind optnone uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { noreturn nounwind "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!50, !51, !52}
!llvm.ident = !{!53}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "__CPROVER_thread_priorities", scope: !2, file: !3, line: 46, type: !48, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "logger1.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AS_NI/logger1")
!4 = !{}
!5 = !{!0, !6, !14, !17, !19, !24, !26, !28, !30, !32, !34, !36, !38, !40, !42, !44, !46}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression())
!7 = distinct !DIGlobalVariable(name: "__CPROVER_threads", scope: !2, file: !3, line: 47, type: !8, isLocal: false, isDefinition: true)
!8 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, elements: !12)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!11 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!12 = !{!13}
!13 = !DISubrange(count: 2)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(name: "numberOfRecords", scope: !2, file: !3, line: 10, type: !16, isLocal: false, isDefinition: true)
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "records", scope: !2, file: !3, line: 12, type: !16, isLocal: false, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "msgBuffer", scope: !2, file: !3, line: 15, type: !21, isLocal: false, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 2048, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 64)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "intervalCounter", scope: !2, file: !3, line: 17, type: !16, isLocal: false, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(name: "tickCounter", scope: !2, file: !3, line: 18, type: !16, isLocal: false, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(name: "interval", scope: !2, file: !3, line: 19, type: !16, isLocal: false, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(name: "startTime", scope: !2, file: !3, line: 20, type: !16, isLocal: false, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(name: "decodingStatus", scope: !2, file: !3, line: 21, type: !16, isLocal: false, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "cmd", scope: !2, file: !3, line: 23, type: !16, isLocal: false, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "sendit", scope: !2, file: !3, line: 24, type: !16, isLocal: false, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "systemState", scope: !2, file: !3, line: 28, type: !16, isLocal: false, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "rspStatus", scope: !2, file: !3, line: 29, type: !16, isLocal: false, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 51, type: !16, isLocal: false, isDefinition: true)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 51, type: !16, isLocal: false, isDefinition: true)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 51, type: !16, isLocal: false, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 64, elements: !12)
!49 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !16)
!50 = !{i32 7, !"Dwarf Version", i32 4}
!51 = !{i32 2, !"Debug Info Version", i32 3}
!52 = !{i32 1, !"wchar_size", i32 4}
!53 = !{!"clang version 12.0.1"}
!54 = distinct !DISubprogram(name: "stop", scope: !3, file: !3, line: 53, type: !55, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!55 = !DISubroutineType(types: !56)
!56 = !{null}
!57 = !DILocation(line: 56, column: 17, scope: !54)
!58 = !DILocation(line: 57, column: 1, scope: !54)
!59 = distinct !DISubprogram(name: "start", scope: !3, file: !3, line: 59, type: !60, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!60 = !DISubroutineType(types: !61)
!61 = !{null, !16, !16}
!62 = !DILocalVariable(name: "_startTime", arg: 1, scope: !59, file: !3, line: 59, type: !16)
!63 = !DILocation(line: 59, column: 16, scope: !59)
!64 = !DILocalVariable(name: "_interval", arg: 2, scope: !59, file: !3, line: 59, type: !16)
!65 = !DILocation(line: 59, column: 32, scope: !59)
!66 = !DILocation(line: 61, column: 9, scope: !67)
!67 = distinct !DILexicalBlock(scope: !59, file: !3, line: 61, column: 9)
!68 = !DILocation(line: 61, column: 24, scope: !67)
!69 = !DILocation(line: 61, column: 27, scope: !67)
!70 = !DILocation(line: 61, column: 9, scope: !59)
!71 = !DILocation(line: 63, column: 21, scope: !72)
!72 = distinct !DILexicalBlock(scope: !67, file: !3, line: 61, column: 34)
!73 = !DILocation(line: 64, column: 5, scope: !72)
!74 = !DILocation(line: 65, column: 21, scope: !59)
!75 = !DILocation(line: 66, column: 17, scope: !59)
!76 = !DILocation(line: 67, column: 21, scope: !59)
!77 = !DILocation(line: 68, column: 17, scope: !59)
!78 = !DILocation(line: 68, column: 15, scope: !59)
!79 = !DILocation(line: 69, column: 16, scope: !59)
!80 = !DILocation(line: 69, column: 14, scope: !59)
!81 = !DILocation(line: 70, column: 17, scope: !59)
!82 = !DILocation(line: 73, column: 1, scope: !59)
!83 = distinct !DISubprogram(name: "task_main", scope: !3, file: !3, line: 77, type: !55, scopeLine: 78, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!84 = !DILocation(line: 82, column: 20, scope: !83)
!85 = !DILocation(line: 83, column: 31, scope: !83)
!86 = !DILocation(line: 83, column: 13, scope: !83)
!87 = !DILocation(line: 84, column: 28, scope: !83)
!88 = !DILocation(line: 84, column: 13, scope: !83)
!89 = !DILocation(line: 86, column: 13, scope: !83)
!90 = !DILocation(line: 87, column: 21, scope: !83)
!91 = !DILocation(line: 88, column: 24, scope: !83)
!92 = !DILocation(line: 89, column: 9, scope: !93)
!93 = distinct !DILexicalBlock(scope: !94, file: !3, line: 89, column: 9)
!94 = distinct !DILexicalBlock(scope: !83, file: !3, line: 89, column: 9)
!95 = !DILocation(line: 89, column: 9, scope: !94)
!96 = !DILocation(line: 91, column: 19, scope: !83)
!97 = !DILocation(line: 91, column: 17, scope: !83)
!98 = !DILocation(line: 92, column: 24, scope: !83)
!99 = !DILocation(line: 93, column: 13, scope: !83)
!100 = !DILocation(line: 95, column: 1, scope: !83)
!101 = distinct !DISubprogram(name: "isr1", scope: !3, file: !3, line: 99, type: !55, scopeLine: 100, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!102 = !DILocation(line: 104, column: 13, scope: !101)
!103 = !DILocation(line: 105, column: 13, scope: !101)
!104 = !DILocation(line: 108, column: 13, scope: !101)
!105 = !DILocation(line: 110, column: 19, scope: !101)
!106 = !DILocation(line: 111, column: 24, scope: !101)
!107 = !DILocation(line: 113, column: 12, scope: !108)
!108 = distinct !DILexicalBlock(scope: !101, file: !3, line: 113, column: 12)
!109 = !DILocation(line: 113, column: 15, scope: !108)
!110 = !DILocation(line: 113, column: 19, scope: !108)
!111 = !DILocation(line: 113, column: 22, scope: !108)
!112 = !DILocation(line: 113, column: 25, scope: !108)
!113 = !DILocation(line: 113, column: 29, scope: !108)
!114 = !DILocation(line: 114, column: 17, scope: !108)
!115 = !DILocation(line: 114, column: 20, scope: !108)
!116 = !DILocation(line: 114, column: 24, scope: !108)
!117 = !DILocation(line: 114, column: 27, scope: !108)
!118 = !DILocation(line: 114, column: 30, scope: !108)
!119 = !DILocation(line: 113, column: 12, scope: !101)
!120 = !DILocation(line: 115, column: 28, scope: !121)
!121 = distinct !DILexicalBlock(scope: !108, file: !3, line: 114, column: 35)
!122 = !DILocation(line: 116, column: 9, scope: !121)
!123 = !DILocation(line: 118, column: 13, scope: !124)
!124 = distinct !DILexicalBlock(scope: !101, file: !3, line: 118, column: 13)
!125 = !DILocation(line: 118, column: 23, scope: !124)
!126 = !DILocation(line: 118, column: 13, scope: !101)
!127 = !DILocation(line: 119, column: 17, scope: !128)
!128 = distinct !DILexicalBlock(scope: !129, file: !3, line: 119, column: 17)
!129 = distinct !DILexicalBlock(scope: !124, file: !3, line: 118, column: 29)
!130 = !DILocation(line: 119, column: 21, scope: !128)
!131 = !DILocation(line: 119, column: 17, scope: !129)
!132 = !DILocation(line: 120, column: 21, scope: !133)
!133 = distinct !DILexicalBlock(scope: !134, file: !3, line: 120, column: 21)
!134 = distinct !DILexicalBlock(scope: !128, file: !3, line: 119, column: 27)
!135 = !DILocation(line: 120, column: 33, scope: !133)
!136 = !DILocation(line: 120, column: 21, scope: !134)
!137 = !DILocation(line: 121, column: 31, scope: !138)
!138 = distinct !DILexicalBlock(scope: !133, file: !3, line: 120, column: 39)
!139 = !DILocation(line: 122, column: 17, scope: !138)
!140 = !DILocation(line: 124, column: 33, scope: !141)
!141 = distinct !DILexicalBlock(scope: !133, file: !3, line: 122, column: 24)
!142 = !DILocation(line: 127, column: 24, scope: !134)
!143 = !DILocation(line: 128, column: 13, scope: !134)
!144 = !DILocation(line: 129, column: 17, scope: !145)
!145 = distinct !DILexicalBlock(scope: !129, file: !3, line: 129, column: 17)
!146 = !DILocation(line: 129, column: 21, scope: !145)
!147 = !DILocation(line: 129, column: 17, scope: !129)
!148 = !DILocation(line: 131, column: 23, scope: !149)
!149 = distinct !DILexicalBlock(scope: !145, file: !3, line: 129, column: 27)
!150 = !DILocation(line: 132, column: 13, scope: !149)
!151 = !DILocation(line: 133, column: 17, scope: !152)
!152 = distinct !DILexicalBlock(scope: !129, file: !3, line: 133, column: 17)
!153 = !DILocation(line: 133, column: 21, scope: !152)
!154 = !DILocation(line: 133, column: 17, scope: !129)
!155 = !DILocation(line: 135, column: 23, scope: !156)
!156 = distinct !DILexicalBlock(scope: !152, file: !3, line: 133, column: 27)
!157 = !DILocation(line: 136, column: 13, scope: !156)
!158 = !DILocation(line: 137, column: 17, scope: !159)
!159 = distinct !DILexicalBlock(scope: !129, file: !3, line: 137, column: 17)
!160 = !DILocation(line: 137, column: 21, scope: !159)
!161 = !DILocation(line: 137, column: 17, scope: !129)
!162 = !DILocation(line: 138, column: 21, scope: !163)
!163 = distinct !DILexicalBlock(scope: !164, file: !3, line: 138, column: 21)
!164 = distinct !DILexicalBlock(scope: !159, file: !3, line: 137, column: 27)
!165 = !DILocation(line: 138, column: 33, scope: !163)
!166 = !DILocation(line: 138, column: 21, scope: !164)
!167 = !DILocation(line: 139, column: 31, scope: !168)
!168 = distinct !DILexicalBlock(scope: !163, file: !3, line: 138, column: 39)
!169 = !DILocation(line: 140, column: 17, scope: !168)
!170 = !DILocation(line: 141, column: 35, scope: !171)
!171 = distinct !DILexicalBlock(scope: !163, file: !3, line: 140, column: 24)
!172 = !DILocation(line: 141, column: 51, scope: !171)
!173 = !DILocation(line: 141, column: 25, scope: !171)
!174 = !DILocation(line: 142, column: 25, scope: !175)
!175 = distinct !DILexicalBlock(scope: !171, file: !3, line: 142, column: 25)
!176 = !DILocation(line: 142, column: 33, scope: !175)
!177 = !DILocation(line: 142, column: 25, scope: !171)
!178 = !DILocation(line: 143, column: 37, scope: !179)
!179 = distinct !DILexicalBlock(scope: !175, file: !3, line: 142, column: 40)
!180 = !DILocation(line: 144, column: 21, scope: !179)
!181 = !DILocation(line: 145, column: 37, scope: !171)
!182 = !DILocation(line: 146, column: 33, scope: !171)
!183 = !DILocation(line: 147, column: 37, scope: !171)
!184 = !DILocation(line: 148, column: 33, scope: !171)
!185 = !DILocation(line: 148, column: 31, scope: !171)
!186 = !DILocation(line: 149, column: 32, scope: !171)
!187 = !DILocation(line: 149, column: 30, scope: !171)
!188 = !DILocation(line: 150, column: 33, scope: !171)
!189 = !DILocation(line: 152, column: 25, scope: !190)
!190 = distinct !DILexicalBlock(scope: !171, file: !3, line: 152, column: 25)
!191 = !DILocation(line: 152, column: 41, scope: !190)
!192 = !DILocation(line: 152, column: 25, scope: !171)
!193 = !DILocation(line: 153, column: 25, scope: !194)
!194 = distinct !DILexicalBlock(scope: !195, file: !3, line: 153, column: 25)
!195 = distinct !DILexicalBlock(scope: !196, file: !3, line: 153, column: 25)
!196 = distinct !DILexicalBlock(scope: !190, file: !3, line: 152, column: 47)
!197 = !DILocation(line: 156, column: 28, scope: !171)
!198 = !DILocation(line: 159, column: 13, scope: !164)
!199 = !DILocation(line: 160, column: 9, scope: !129)
!200 = !DILocation(line: 163, column: 1, scope: !101)
!201 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 164, type: !55, scopeLine: 164, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!202 = !DILocation(line: 165, column: 13, scope: !201)
!203 = !DILocation(line: 166, column: 1, scope: !201)
!204 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 168, type: !205, scopeLine: 168, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!205 = !DISubroutineType(types: !206)
!206 = !{!16}
!207 = !DILocation(line: 169, column: 17, scope: !204)
!208 = !DILocation(line: 178, column: 5, scope: !204)
