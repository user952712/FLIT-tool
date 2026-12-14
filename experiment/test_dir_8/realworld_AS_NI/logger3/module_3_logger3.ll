; ModuleID = 'module_2_logger3.ll'
source_filename = "logger3.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@systemState = dso_local global i32 0, align 4, !dbg !0
@numberOfRecords = dso_local global i32 0, align 4, !dbg !6
@intervalCounter = dso_local global i32 0, align 4, !dbg !16
@tickCounter = dso_local global i32 0, align 4, !dbg !18
@startTime = dso_local global i32 0, align 4, !dbg !22
@interval = dso_local global i32 0, align 4, !dbg !20
@cnt1 = dso_local global i32 0, align 4, !dbg !32
@.str = private unnamed_addr constant [17 x i8] c"tickCounter == 0\00", align 1
@.str.1 = private unnamed_addr constant [10 x i8] c"logger3.c\00", align 1
@__PRETTY_FUNCTION__.task_main = private unnamed_addr constant [17 x i8] c"void task_main()\00", align 1
@records = dso_local global i32 0, align 4, !dbg !9
@__PRETTY_FUNCTION__.isr1 = private unnamed_addr constant [12 x i8] c"void isr1()\00", align 1
@cnt3 = dso_local global i32 0, align 4, !dbg !36
@cnt4 = dso_local global i32 0, align 4, !dbg !38
@cmd = dso_local global i32 0, align 4, !dbg !26
@rspStatus = dso_local global i32 0, align 4, !dbg !30
@decodingStatus = dso_local global i32 0, align 4, !dbg !24
@sendit = dso_local global i32 0, align 4, !dbg !28
@.str.2 = private unnamed_addr constant [19 x i8] c"numberOfRecords==0\00", align 1
@__PRETTY_FUNCTION__.isr2 = private unnamed_addr constant [12 x i8] c"void isr2()\00", align 1
@cnt2 = dso_local global i32 0, align 4, !dbg !34
@.str.3 = private unnamed_addr constant [17 x i8] c"tickCounter == 1\00", align 1
@__PRETTY_FUNCTION__.isr3 = private unnamed_addr constant [12 x i8] c"void isr3()\00", align 1
@msgBuffer = dso_local global [64 x i32] zeroinitializer, align 16, !dbg !11
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [4 x void ()*] [void ()* @isr1, void ()* @isr2, void ()* @isr3, void ()* @task_main]
@__thread_functions__ = constant void ()** getelementptr inbounds ([4 x void ()*], [4 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 4
@__thread_priorities_internal_array = private constant [4 x i32] [i32 1, i32 2, i32 3, i32 0]
@__thread_priorities__ = constant i32* getelementptr inbounds ([4 x i32], [4 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stop() #0 !dbg !44 {
entry:
  store i32 0, i32* @systemState, align 4, !dbg !47
  ret void, !dbg !48
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @start(i32 %_startTime, i32 %_interval) #0 !dbg !49 {
entry:
  %_startTime.addr = alloca i32, align 4
  %_interval.addr = alloca i32, align 4
  store i32 %_startTime, i32* %_startTime.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %_startTime.addr, metadata !52, metadata !DIExpression()), !dbg !53
  store i32 %_interval, i32* %_interval.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %_interval.addr, metadata !54, metadata !DIExpression()), !dbg !55
  %0 = load i32, i32* @numberOfRecords, align 4, !dbg !56
  %add = add nsw i32 %0, 1, !dbg !58
  %cmp = icmp sge i32 %add, 64, !dbg !59
  br i1 %cmp, label %if.then, label %if.end, !dbg !60

if.then:                                          ; preds = %entry
  store i32 0, i32* @systemState, align 4, !dbg !61
  br label %if.end, !dbg !63

if.end:                                           ; preds = %if.then, %entry
  store i32 0, i32* @intervalCounter, align 4, !dbg !64
  store i32 0, i32* @tickCounter, align 4, !dbg !65
  store i32 0, i32* @numberOfRecords, align 4, !dbg !66
  %1 = load i32, i32* %_startTime.addr, align 4, !dbg !67
  store i32 %1, i32* @startTime, align 4, !dbg !68
  %2 = load i32, i32* %_interval.addr, align 4, !dbg !69
  store i32 %2, i32* @interval, align 4, !dbg !70
  store i32 1, i32* @systemState, align 4, !dbg !71
  ret void, !dbg !72
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_main() #0 !dbg !73 {
entry:
  call void @_sym_notify_basic_block(i64 114792816)
  %tmp_tickCounter = alloca i32, align 4
  %tmp_interval = alloca i32, align 4
  %value = alloca i32, align 4
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !74
  call void @__schedule__(i32 16, i32 86, i32 3, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !74
  %1 = load i32, i32* @cnt1, align 4, !dbg !74
  %2 = icmp eq i8* null, %0, !dbg !74
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !74

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !74
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !74
  br label %entry.split.split, !dbg !74

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !74
  %inc = add nsw i32 %1, 1, !dbg !74
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %5, i1 true), !dbg !74
  call void @__schedule__(i32 17, i32 86, i32 3, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !74
  store i32 %inc, i32* @cnt1, align 4, !dbg !74
  %6 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i1 true), !dbg !75
  call void @__schedule__(i32 18, i32 87, i32 3, i32 0, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !75
  %7 = load i32, i32* @tickCounter, align 4, !dbg !75
  %8 = ptrtoint i32* %tmp_tickCounter to i64, !dbg !76
  call void @_sym_write_memory(i64 %8, i64 4, i8* %6, i1 true), !dbg !76
  %9 = bitcast i32* %tmp_tickCounter to i8*, !dbg !76
  call void @__schedule__(i32 19, i32 87, i32 3, i32 1, i8* %9, i32 4), !dbg !76
  store i32 %7, i32* %tmp_tickCounter, align 4, !dbg !76
  %10 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @interval to i64), i64 4, i1 true), !dbg !77
  call void @__schedule__(i32 20, i32 88, i32 3, i32 0, i8* bitcast (i32* @interval to i8*), i32 4), !dbg !77
  %11 = load i32, i32* @interval, align 4, !dbg !77
  %12 = ptrtoint i32* %tmp_interval to i64, !dbg !78
  call void @_sym_write_memory(i64 %12, i64 4, i8* %10, i1 true), !dbg !78
  %13 = bitcast i32* %tmp_interval to i8*, !dbg !78
  call void @__schedule__(i32 21, i32 88, i32 3, i32 1, i8* %13, i32 4), !dbg !78
  store i32 %11, i32* %tmp_interval, align 4, !dbg !78
  %14 = ptrtoint i32* %value to i64, !dbg !79
  call void @_sym_write_memory(i64 %14, i64 4, i8* null, i1 true), !dbg !79
  %15 = bitcast i32* %value to i8*, !dbg !79
  call void @__schedule__(i32 22, i32 90, i32 3, i32 1, i8* %15, i32 4), !dbg !79
  store i32 1, i32* %value, align 4, !dbg !79
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i1 true), !dbg !80
  call void @__schedule__(i32 23, i32 92, i32 3, i32 0, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !80
  %17 = load i32, i32* @tickCounter, align 4, !dbg !80
  %18 = icmp eq i8* null, %16, !dbg !80
  br i1 %18, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !80

entry.split.split.split:                          ; preds = %entry.split.split
  %19 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !80
  %20 = call i8* @_sym_build_equal(i8* %16, i8* %19), !dbg !80
  br label %entry.split.split.split.split, !dbg !80

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %21 = phi i8* [ null, %entry.split.split ], [ %20, %entry.split.split.split ], !dbg !80
  %cmp = icmp eq i32 %17, 0, !dbg !80
  %22 = icmp eq i8* null, %21, !dbg !83
  br i1 %22, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !83

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %21, i1 %cmp, i64 114798160, i32 0, i32 3, i32 92), !dbg !83
  br label %entry.split.split.split.split.split.split, !dbg !83

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  br i1 %cmp, label %if.then, label %if.else, !dbg !83

if.then:                                          ; preds = %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114793488), !dbg !83
  br label %if.end, !dbg !83

if.else:                                          ; preds = %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114793568), !dbg !80
  call void @_sym_notify_call(i64 114770688), !dbg !80
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !80
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !80
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !80
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !80
  call void @__dd4av_assert_fail__(i32 92, i32 3), !dbg !80
  call void @_sym_notify_ret(i64 114770688), !dbg !80
  unreachable, !dbg !80

if.end:                                           ; preds = %if.then
  call void @_sym_notify_basic_block(i64 114793648), !dbg !84
  %23 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @intervalCounter to i64), i64 4, i1 true), !dbg !84
  call void @__schedule__(i32 24, i32 96, i32 3, i32 0, i8* bitcast (i32* @intervalCounter to i8*), i32 4), !dbg !84
  %24 = load i32, i32* @intervalCounter, align 4, !dbg !84
  %25 = icmp eq i8* null, %23, !dbg !84
  br i1 %25, label %if.end.split.split, label %if.end.split, !dbg !84

if.end.split:                                     ; preds = %if.end
  %26 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !84
  %27 = call i8* @_sym_build_add(i8* %23, i8* %26), !dbg !84
  br label %if.end.split.split, !dbg !84

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %28 = phi i8* [ null, %if.end ], [ %27, %if.end.split ], !dbg !84
  %inc1 = add nsw i32 %24, 1, !dbg !84
  call void @_sym_write_memory(i64 ptrtoint (i32* @intervalCounter to i64), i64 4, i8* %28, i1 true), !dbg !84
  call void @__schedule__(i32 25, i32 96, i32 3, i32 1, i8* bitcast (i32* @intervalCounter to i8*), i32 4), !dbg !84
  store i32 %inc1, i32* @intervalCounter, align 4, !dbg !84
  %29 = ptrtoint i32* %value to i64, !dbg !85
  %30 = call i8* @_sym_read_memory(i64 %29, i64 4, i1 true), !dbg !85
  %31 = bitcast i32* %value to i8*, !dbg !85
  call void @__schedule__(i32 26, i32 98, i32 3, i32 0, i8* %31, i32 4), !dbg !85
  %32 = load i32, i32* %value, align 4, !dbg !85
  call void @_sym_write_memory(i64 ptrtoint (i32* @records to i64), i64 4, i8* %30, i1 true), !dbg !86
  call void @__schedule__(i32 27, i32 98, i32 3, i32 1, i8* bitcast (i32* @records to i8*), i32 4), !dbg !86
  store i32 %32, i32* @records, align 4, !dbg !86
  %33 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i1 true), !dbg !87
  call void @__schedule__(i32 28, i32 99, i32 3, i32 0, i8* bitcast (i32* @numberOfRecords to i8*), i32 4), !dbg !87
  %34 = load i32, i32* @numberOfRecords, align 4, !dbg !87
  %35 = icmp eq i8* null, %33, !dbg !87
  br i1 %35, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !87

if.end.split.split.split:                         ; preds = %if.end.split.split
  %36 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !87
  %37 = call i8* @_sym_build_add(i8* %33, i8* %36), !dbg !87
  br label %if.end.split.split.split.split, !dbg !87

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  %38 = phi i8* [ null, %if.end.split.split ], [ %37, %if.end.split.split.split ], !dbg !87
  %inc2 = add nsw i32 %34, 1, !dbg !87
  call void @_sym_write_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i8* %38, i1 true), !dbg !87
  call void @__schedule__(i32 29, i32 99, i32 3, i32 1, i8* bitcast (i32* @numberOfRecords to i8*), i32 4), !dbg !87
  store i32 %inc2, i32* @numberOfRecords, align 4, !dbg !87
  call void @__schedule__(i32 -1, i32 101, i32 3, i32 3, i8* null, i32 -1), !dbg !88
  ret void, !dbg !88
}

; Function Attrs: noreturn nounwind
declare dso_local void @__assert_fail(i8*, i8*, i32, i8*) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr1() #0 !dbg !89 {
entry:
  call void @_sym_notify_basic_block(i64 114802368), !dbg !90
  call void @_sym_write_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i8* null, i1 true), !dbg !90
  call void @__schedule__(i32 30, i32 111, i32 0, i32 1, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !90
  store i32 0, i32* @tickCounter, align 4, !dbg !90
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i1 true), !dbg !91
  call void @__schedule__(i32 31, i32 113, i32 0, i32 0, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !91
  %1 = load i32, i32* @tickCounter, align 4, !dbg !91
  %2 = icmp eq i8* null, %0, !dbg !91
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !91

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !91
  %4 = call i8* @_sym_build_equal(i8* %0, i8* %3), !dbg !91
  br label %entry.split.split, !dbg !91

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !91
  %cmp = icmp eq i32 %1, 0, !dbg !91
  %6 = icmp eq i8* null, %5, !dbg !94
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !94

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 114806480, i32 1, i32 0, i32 113), !dbg !94
  br label %entry.split.split.split.split, !dbg !94

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.else, !dbg !94

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 114805136), !dbg !94
  br label %if.end, !dbg !94

if.else:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 114805216), !dbg !91
  call void @_sym_notify_call(i64 114806880), !dbg !91
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !91
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !91
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !91
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !91
  call void @__dd4av_assert_fail__(i32 113, i32 0), !dbg !91
  call void @_sym_notify_ret(i64 114806880), !dbg !91
  unreachable, !dbg !91

if.end:                                           ; preds = %if.then
  call void @_sym_notify_basic_block(i64 114805296), !dbg !95
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !95
  call void @__schedule__(i32 32, i32 117, i32 0, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !95
  %8 = load i32, i32* @cnt3, align 4, !dbg !95
  %9 = icmp eq i8* null, %7, !dbg !95
  br i1 %9, label %if.end.split.split, label %if.end.split, !dbg !95

if.end.split:                                     ; preds = %if.end
  %10 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !95
  %11 = call i8* @_sym_build_add(i8* %7, i8* %10), !dbg !95
  br label %if.end.split.split, !dbg !95

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %12 = phi i8* [ null, %if.end ], [ %11, %if.end.split ], !dbg !95
  %inc = add nsw i32 %8, 1, !dbg !95
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %12, i1 true), !dbg !95
  call void @__schedule__(i32 33, i32 117, i32 0, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !95
  store i32 %inc, i32* @cnt3, align 4, !dbg !95
  call void @__schedule__(i32 -1, i32 120, i32 0, i32 3, i8* null, i32 -1), !dbg !96
  ret void, !dbg !96
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr2() #0 !dbg !97 {
entry:
  call void @_sym_notify_basic_block(i64 114807552)
  %_startTime = alloca i32, align 4
  %_interval = alloca i32, align 4
  %tmp_num = alloca i32, align 4
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !98
  call void @__schedule__(i32 34, i32 129, i32 1, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !98
  %1 = load i32, i32* @cnt4, align 4, !dbg !98
  %2 = icmp eq i8* null, %0, !dbg !98
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !98

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !98
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !98
  br label %entry.split.split, !dbg !98

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !98
  %inc = add nsw i32 %1, 1, !dbg !98
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %5, i1 true), !dbg !98
  call void @__schedule__(i32 35, i32 129, i32 1, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !98
  store i32 %inc, i32* @cnt4, align 4, !dbg !98
  %6 = ptrtoint i32* %_startTime to i64, !dbg !99
  call void @_sym_write_memory(i64 %6, i64 4, i8* null, i1 true), !dbg !99
  %7 = bitcast i32* %_startTime to i8*, !dbg !99
  call void @__schedule__(i32 36, i32 132, i32 1, i32 1, i8* %7, i32 4), !dbg !99
  store i32 1, i32* %_startTime, align 4, !dbg !99
  %8 = ptrtoint i32* %_interval to i64, !dbg !100
  call void @_sym_write_memory(i64 %8, i64 4, i8* null, i1 true), !dbg !100
  %9 = bitcast i32* %_interval to i8*, !dbg !100
  call void @__schedule__(i32 37, i32 133, i32 1, i32 1, i8* %9, i32 4), !dbg !100
  store i32 1, i32* %_interval, align 4, !dbg !100
  call void @_sym_write_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i8* null, i1 true), !dbg !101
  call void @__schedule__(i32 38, i32 136, i32 1, i32 1, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !101
  store i32 0, i32* @cmd, align 4, !dbg !101
  call void @_sym_write_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i8* null, i1 true), !dbg !102
  call void @__schedule__(i32 39, i32 138, i32 1, i32 1, i8* bitcast (i32* @rspStatus to i8*), i32 4), !dbg !102
  store i32 1, i32* @rspStatus, align 4, !dbg !102
  call void @_sym_write_memory(i64 ptrtoint (i32* @decodingStatus to i64), i64 4, i8* null, i1 true), !dbg !103
  call void @__schedule__(i32 40, i32 139, i32 1, i32 1, i8* bitcast (i32* @decodingStatus to i8*), i32 4), !dbg !103
  store i32 0, i32* @decodingStatus, align 4, !dbg !103
  %10 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !104
  call void @__schedule__(i32 41, i32 141, i32 1, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !104
  %11 = load i32, i32* @cmd, align 4, !dbg !104
  %12 = icmp eq i8* null, %10, !dbg !106
  br i1 %12, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !106

entry.split.split.split:                          ; preds = %entry.split.split
  %13 = call i8* @_sym_build_integer(i64 2, i8 32), !dbg !106
  %14 = call i8* @_sym_build_equal(i8* %10, i8* %13), !dbg !106
  br label %entry.split.split.split.split, !dbg !106

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %15 = phi i8* [ null, %entry.split.split ], [ %14, %entry.split.split.split ], !dbg !106
  %cmp = icmp eq i32 %11, 2, !dbg !106
  %16 = icmp eq i8* null, %15, !dbg !107
  br i1 %16, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !107

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %15, i1 %cmp, i64 114815760, i32 2, i32 1, i32 141), !dbg !107
  br label %entry.split.split.split.split.split.split, !dbg !107

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !107

lor.lhs.false:                                    ; preds = %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114808288), !dbg !108
  %17 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !108
  call void @__schedule__(i32 42, i32 141, i32 1, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !108
  %18 = load i32, i32* @cmd, align 4, !dbg !108
  %19 = icmp eq i8* null, %17, !dbg !109
  br i1 %19, label %lor.lhs.false.split.split, label %lor.lhs.false.split, !dbg !109

lor.lhs.false.split:                              ; preds = %lor.lhs.false
  %20 = call i8* @_sym_build_integer(i64 3, i8 32), !dbg !109
  %21 = call i8* @_sym_build_equal(i8* %17, i8* %20), !dbg !109
  br label %lor.lhs.false.split.split, !dbg !109

lor.lhs.false.split.split:                        ; preds = %lor.lhs.false.split, %lor.lhs.false
  %22 = phi i8* [ null, %lor.lhs.false ], [ %21, %lor.lhs.false.split ], !dbg !109
  %cmp1 = icmp eq i32 %18, 3, !dbg !109
  %23 = icmp eq i8* null, %22, !dbg !110
  br i1 %23, label %lor.lhs.false.split.split.split.split, label %lor.lhs.false.split.split.split, !dbg !110

lor.lhs.false.split.split.split:                  ; preds = %lor.lhs.false.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp1, i64 114816336, i32 3, i32 1, i32 141), !dbg !110
  br label %lor.lhs.false.split.split.split.split, !dbg !110

lor.lhs.false.split.split.split.split:            ; preds = %lor.lhs.false.split.split.split, %lor.lhs.false.split.split
  br i1 %cmp1, label %if.then, label %lor.lhs.false2, !dbg !110

lor.lhs.false2:                                   ; preds = %lor.lhs.false.split.split.split.split
  call void @_sym_notify_basic_block(i64 114808368), !dbg !111
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !111
  call void @__schedule__(i32 43, i32 142, i32 1, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !111
  %25 = load i32, i32* @cmd, align 4, !dbg !111
  %26 = icmp eq i8* null, %24, !dbg !112
  br i1 %26, label %lor.lhs.false2.split.split, label %lor.lhs.false2.split, !dbg !112

lor.lhs.false2.split:                             ; preds = %lor.lhs.false2
  %27 = call i8* @_sym_build_integer(i64 4, i8 32), !dbg !112
  %28 = call i8* @_sym_build_equal(i8* %24, i8* %27), !dbg !112
  br label %lor.lhs.false2.split.split, !dbg !112

lor.lhs.false2.split.split:                       ; preds = %lor.lhs.false2.split, %lor.lhs.false2
  %29 = phi i8* [ null, %lor.lhs.false2 ], [ %28, %lor.lhs.false2.split ], !dbg !112
  %cmp3 = icmp eq i32 %25, 4, !dbg !112
  %30 = icmp eq i8* null, %29, !dbg !113
  br i1 %30, label %lor.lhs.false2.split.split.split.split, label %lor.lhs.false2.split.split.split, !dbg !113

lor.lhs.false2.split.split.split:                 ; preds = %lor.lhs.false2.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp3, i64 114816912, i32 4, i32 1, i32 142), !dbg !113
  br label %lor.lhs.false2.split.split.split.split, !dbg !113

lor.lhs.false2.split.split.split.split:           ; preds = %lor.lhs.false2.split.split.split, %lor.lhs.false2.split.split
  br i1 %cmp3, label %if.then, label %lor.lhs.false4, !dbg !113

lor.lhs.false4:                                   ; preds = %lor.lhs.false2.split.split.split.split
  call void @_sym_notify_basic_block(i64 114808448), !dbg !114
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !114
  call void @__schedule__(i32 44, i32 142, i32 1, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !114
  %32 = load i32, i32* @cmd, align 4, !dbg !114
  %33 = icmp eq i8* null, %31, !dbg !115
  br i1 %33, label %lor.lhs.false4.split.split, label %lor.lhs.false4.split, !dbg !115

lor.lhs.false4.split:                             ; preds = %lor.lhs.false4
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !115
  %35 = call i8* @_sym_build_equal(i8* %31, i8* %34), !dbg !115
  br label %lor.lhs.false4.split.split, !dbg !115

lor.lhs.false4.split.split:                       ; preds = %lor.lhs.false4.split, %lor.lhs.false4
  %36 = phi i8* [ null, %lor.lhs.false4 ], [ %35, %lor.lhs.false4.split ], !dbg !115
  %cmp5 = icmp eq i32 %32, 1, !dbg !115
  %37 = icmp eq i8* null, %36, !dbg !116
  br i1 %37, label %lor.lhs.false4.split.split.split.split, label %lor.lhs.false4.split.split.split, !dbg !116

lor.lhs.false4.split.split.split:                 ; preds = %lor.lhs.false4.split.split
  call void @_sym_push_path_constraint_schedule(i8* %36, i1 %cmp5, i64 114817488, i32 5, i32 1, i32 141), !dbg !116
  br label %lor.lhs.false4.split.split.split.split, !dbg !116

lor.lhs.false4.split.split.split.split:           ; preds = %lor.lhs.false4.split.split.split, %lor.lhs.false4.split.split
  br i1 %cmp5, label %if.then, label %if.end, !dbg !116

if.then:                                          ; preds = %lor.lhs.false4.split.split.split.split, %lor.lhs.false2.split.split.split.split, %lor.lhs.false.split.split.split.split, %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114808528), !dbg !117
  call void @_sym_write_memory(i64 ptrtoint (i32* @decodingStatus to i64), i64 4, i8* null, i1 true), !dbg !117
  call void @__schedule__(i32 45, i32 143, i32 1, i32 1, i8* bitcast (i32* @decodingStatus to i8*), i32 4), !dbg !117
  store i32 1, i32* @decodingStatus, align 4, !dbg !117
  br label %if.end, !dbg !119

if.end:                                           ; preds = %if.then, %lor.lhs.false4.split.split.split.split
  call void @_sym_notify_basic_block(i64 114808608), !dbg !120
  %38 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i1 true), !dbg !120
  call void @__schedule__(i32 46, i32 146, i32 1, i32 0, i8* bitcast (i32* @rspStatus to i8*), i32 4), !dbg !120
  %39 = load i32, i32* @rspStatus, align 4, !dbg !120
  %40 = icmp eq i8* null, %38, !dbg !122
  br i1 %40, label %if.end.split.split, label %if.end.split, !dbg !122

if.end.split:                                     ; preds = %if.end
  %41 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !122
  %42 = call i8* @_sym_build_equal(i8* %38, i8* %41), !dbg !122
  br label %if.end.split.split, !dbg !122

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %43 = phi i8* [ null, %if.end ], [ %42, %if.end.split ], !dbg !122
  %cmp6 = icmp eq i32 %39, 1, !dbg !122
  %44 = icmp eq i8* null, %43, !dbg !123
  br i1 %44, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !123

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %43, i1 %cmp6, i64 114818416, i32 6, i32 1, i32 146), !dbg !123
  br label %if.end.split.split.split.split, !dbg !123

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp6, label %if.then7, label %if.end34, !dbg !123

if.then7:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 114808688), !dbg !124
  %45 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !124
  call void @__schedule__(i32 47, i32 147, i32 1, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !124
  %46 = load i32, i32* @cmd, align 4, !dbg !124
  %47 = icmp eq i8* null, %45, !dbg !127
  br i1 %47, label %if.then7.split.split, label %if.then7.split, !dbg !127

if.then7.split:                                   ; preds = %if.then7
  %48 = call i8* @_sym_build_integer(i64 2, i8 32), !dbg !127
  %49 = call i8* @_sym_build_equal(i8* %45, i8* %48), !dbg !127
  br label %if.then7.split.split, !dbg !127

if.then7.split.split:                             ; preds = %if.then7.split, %if.then7
  %50 = phi i8* [ null, %if.then7 ], [ %49, %if.then7.split ], !dbg !127
  %cmp8 = icmp eq i32 %46, 2, !dbg !127
  %51 = icmp eq i8* null, %50, !dbg !128
  br i1 %51, label %if.then7.split.split.split.split, label %if.then7.split.split.split, !dbg !128

if.then7.split.split.split:                       ; preds = %if.then7.split.split
  call void @_sym_push_path_constraint_schedule(i8* %50, i1 %cmp8, i64 114818992, i32 7, i32 1, i32 147), !dbg !128
  br label %if.then7.split.split.split.split, !dbg !128

if.then7.split.split.split.split:                 ; preds = %if.then7.split.split.split, %if.then7.split.split
  br i1 %cmp8, label %if.then9, label %if.end13, !dbg !128

if.then9:                                         ; preds = %if.then7.split.split.split.split
  call void @_sym_notify_basic_block(i64 114808768), !dbg !129
  %52 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i1 true), !dbg !129
  call void @__schedule__(i32 48, i32 148, i32 1, i32 0, i8* bitcast (i32* @systemState to i8*), i32 4), !dbg !129
  %53 = load i32, i32* @systemState, align 4, !dbg !129
  %54 = icmp eq i8* null, %52, !dbg !132
  br i1 %54, label %if.then9.split.split, label %if.then9.split, !dbg !132

if.then9.split:                                   ; preds = %if.then9
  %55 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !132
  %56 = call i8* @_sym_build_not_equal(i8* %52, i8* %55), !dbg !132
  br label %if.then9.split.split, !dbg !132

if.then9.split.split:                             ; preds = %if.then9.split, %if.then9
  %57 = phi i8* [ null, %if.then9 ], [ %56, %if.then9.split ], !dbg !132
  %cmp10 = icmp ne i32 %53, 1, !dbg !132
  %58 = icmp eq i8* null, %57, !dbg !133
  br i1 %58, label %if.then9.split.split.split.split, label %if.then9.split.split.split, !dbg !133

if.then9.split.split.split:                       ; preds = %if.then9.split.split
  call void @_sym_push_path_constraint_schedule(i8* %57, i1 %cmp10, i64 114819568, i32 8, i32 1, i32 148), !dbg !133
  br label %if.then9.split.split.split.split, !dbg !133

if.then9.split.split.split.split:                 ; preds = %if.then9.split.split.split, %if.then9.split.split
  br i1 %cmp10, label %if.then11, label %if.else, !dbg !133

if.then11:                                        ; preds = %if.then9.split.split.split.split
  call void @_sym_notify_basic_block(i64 114808848), !dbg !134
  call void @_sym_write_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i8* null, i1 true), !dbg !134
  call void @__schedule__(i32 49, i32 149, i32 1, i32 1, i8* bitcast (i32* @rspStatus to i8*), i32 4), !dbg !134
  store i32 0, i32* @rspStatus, align 4, !dbg !134
  br label %if.end12, !dbg !136

if.else:                                          ; preds = %if.then9.split.split.split.split
  call void @_sym_notify_basic_block(i64 114808928), !dbg !137
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !137
  call void @__schedule__(i32 50, i32 152, i32 1, i32 1, i8* bitcast (i32* @systemState to i8*), i32 4), !dbg !137
  store i32 0, i32* @systemState, align 4, !dbg !137
  br label %if.end12

if.end12:                                         ; preds = %if.else, %if.then11
  call void @_sym_notify_basic_block(i64 114809008), !dbg !139
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !139
  call void @__schedule__(i32 51, i32 155, i32 1, i32 1, i8* bitcast (i32* @sendit to i8*), i32 4), !dbg !139
  store i32 1, i32* @sendit, align 4, !dbg !139
  br label %if.end13, !dbg !140

if.end13:                                         ; preds = %if.end12, %if.then7.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809088), !dbg !141
  %59 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !141
  call void @__schedule__(i32 52, i32 157, i32 1, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !141
  %60 = load i32, i32* @cmd, align 4, !dbg !141
  %61 = icmp eq i8* null, %59, !dbg !143
  br i1 %61, label %if.end13.split.split, label %if.end13.split, !dbg !143

if.end13.split:                                   ; preds = %if.end13
  %62 = call i8* @_sym_build_integer(i64 3, i8 32), !dbg !143
  %63 = call i8* @_sym_build_equal(i8* %59, i8* %62), !dbg !143
  br label %if.end13.split.split, !dbg !143

if.end13.split.split:                             ; preds = %if.end13.split, %if.end13
  %64 = phi i8* [ null, %if.end13 ], [ %63, %if.end13.split ], !dbg !143
  %cmp14 = icmp eq i32 %60, 3, !dbg !143
  %65 = icmp eq i8* null, %64, !dbg !144
  br i1 %65, label %if.end13.split.split.split.split, label %if.end13.split.split.split, !dbg !144

if.end13.split.split.split:                       ; preds = %if.end13.split.split
  call void @_sym_push_path_constraint_schedule(i8* %64, i1 %cmp14, i64 114821152, i32 9, i32 1, i32 157), !dbg !144
  br label %if.end13.split.split.split.split, !dbg !144

if.end13.split.split.split.split:                 ; preds = %if.end13.split.split.split, %if.end13.split.split
  br i1 %cmp14, label %if.then15, label %if.end16, !dbg !144

if.then15:                                        ; preds = %if.end13.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809168), !dbg !145
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !145
  call void @__schedule__(i32 53, i32 159, i32 1, i32 1, i8* bitcast (i32* @sendit to i8*), i32 4), !dbg !145
  store i32 1, i32* @sendit, align 4, !dbg !145
  br label %if.end16, !dbg !147

if.end16:                                         ; preds = %if.then15, %if.end13.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809248), !dbg !148
  %66 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !148
  call void @__schedule__(i32 54, i32 161, i32 1, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !148
  %67 = load i32, i32* @cmd, align 4, !dbg !148
  %68 = icmp eq i8* null, %66, !dbg !150
  br i1 %68, label %if.end16.split.split, label %if.end16.split, !dbg !150

if.end16.split:                                   ; preds = %if.end16
  %69 = call i8* @_sym_build_integer(i64 4, i8 32), !dbg !150
  %70 = call i8* @_sym_build_equal(i8* %66, i8* %69), !dbg !150
  br label %if.end16.split.split, !dbg !150

if.end16.split.split:                             ; preds = %if.end16.split, %if.end16
  %71 = phi i8* [ null, %if.end16 ], [ %70, %if.end16.split ], !dbg !150
  %cmp17 = icmp eq i32 %67, 4, !dbg !150
  %72 = icmp eq i8* null, %71, !dbg !151
  br i1 %72, label %if.end16.split.split.split.split, label %if.end16.split.split.split, !dbg !151

if.end16.split.split.split:                       ; preds = %if.end16.split.split
  call void @_sym_push_path_constraint_schedule(i8* %71, i1 %cmp17, i64 114822080, i32 10, i32 1, i32 161), !dbg !151
  br label %if.end16.split.split.split.split, !dbg !151

if.end16.split.split.split.split:                 ; preds = %if.end16.split.split.split, %if.end16.split.split
  br i1 %cmp17, label %if.then18, label %if.end19, !dbg !151

if.then18:                                        ; preds = %if.end16.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809328), !dbg !152
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !152
  call void @__schedule__(i32 55, i32 163, i32 1, i32 1, i8* bitcast (i32* @sendit to i8*), i32 4), !dbg !152
  store i32 1, i32* @sendit, align 4, !dbg !152
  br label %if.end19, !dbg !154

if.end19:                                         ; preds = %if.then18, %if.end16.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809408), !dbg !155
  %73 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !155
  call void @__schedule__(i32 56, i32 165, i32 1, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !155
  %74 = load i32, i32* @cmd, align 4, !dbg !155
  %75 = icmp eq i8* null, %73, !dbg !157
  br i1 %75, label %if.end19.split.split, label %if.end19.split, !dbg !157

if.end19.split:                                   ; preds = %if.end19
  %76 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !157
  %77 = call i8* @_sym_build_equal(i8* %73, i8* %76), !dbg !157
  br label %if.end19.split.split, !dbg !157

if.end19.split.split:                             ; preds = %if.end19.split, %if.end19
  %78 = phi i8* [ null, %if.end19 ], [ %77, %if.end19.split ], !dbg !157
  %cmp20 = icmp eq i32 %74, 0, !dbg !157
  %79 = icmp eq i8* null, %78, !dbg !158
  br i1 %79, label %if.end19.split.split.split.split, label %if.end19.split.split.split, !dbg !158

if.end19.split.split.split:                       ; preds = %if.end19.split.split
  call void @_sym_push_path_constraint_schedule(i8* %78, i1 %cmp20, i64 114823008, i32 11, i32 1, i32 165), !dbg !158
  br label %if.end19.split.split.split.split, !dbg !158

if.end19.split.split.split.split:                 ; preds = %if.end19.split.split.split, %if.end19.split.split
  br i1 %cmp20, label %if.then21, label %if.end33, !dbg !158

if.then21:                                        ; preds = %if.end19.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809488), !dbg !159
  %80 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i1 true), !dbg !159
  call void @__schedule__(i32 57, i32 166, i32 1, i32 0, i8* bitcast (i32* @systemState to i8*), i32 4), !dbg !159
  %81 = load i32, i32* @systemState, align 4, !dbg !159
  %82 = icmp eq i8* null, %80, !dbg !162
  br i1 %82, label %if.then21.split.split, label %if.then21.split, !dbg !162

if.then21.split:                                  ; preds = %if.then21
  %83 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !162
  %84 = call i8* @_sym_build_not_equal(i8* %80, i8* %83), !dbg !162
  br label %if.then21.split.split, !dbg !162

if.then21.split.split:                            ; preds = %if.then21.split, %if.then21
  %85 = phi i8* [ null, %if.then21 ], [ %84, %if.then21.split ], !dbg !162
  %cmp22 = icmp ne i32 %81, 0, !dbg !162
  %86 = icmp eq i8* null, %85, !dbg !163
  br i1 %86, label %if.then21.split.split.split.split, label %if.then21.split.split.split, !dbg !163

if.then21.split.split.split:                      ; preds = %if.then21.split.split
  call void @_sym_push_path_constraint_schedule(i8* %85, i1 %cmp22, i64 114823584, i32 12, i32 1, i32 166), !dbg !163
  br label %if.then21.split.split.split.split, !dbg !163

if.then21.split.split.split.split:                ; preds = %if.then21.split.split.split, %if.then21.split.split
  br i1 %cmp22, label %if.then23, label %if.else24, !dbg !163

if.then23:                                        ; preds = %if.then21.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809568), !dbg !164
  call void @_sym_write_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i8* null, i1 true), !dbg !164
  call void @__schedule__(i32 58, i32 167, i32 1, i32 1, i8* bitcast (i32* @rspStatus to i8*), i32 4), !dbg !164
  store i32 0, i32* @rspStatus, align 4, !dbg !164
  br label %if.end32, !dbg !166

if.else24:                                        ; preds = %if.then21.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809648), !dbg !167
  %87 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i1 true), !dbg !167
  call void @__schedule__(i32 59, i32 169, i32 1, i32 0, i8* bitcast (i32* @numberOfRecords to i8*), i32 4), !dbg !167
  %88 = load i32, i32* @numberOfRecords, align 4, !dbg !167
  %89 = icmp eq i8* null, %87, !dbg !169
  br i1 %89, label %if.else24.split.split, label %if.else24.split, !dbg !169

if.else24.split:                                  ; preds = %if.else24
  %90 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !169
  %91 = call i8* @_sym_build_add(i8* %87, i8* %90), !dbg !169
  br label %if.else24.split.split, !dbg !169

if.else24.split.split:                            ; preds = %if.else24.split, %if.else24
  %92 = phi i8* [ null, %if.else24 ], [ %91, %if.else24.split ], !dbg !169
  %add = add nsw i32 %88, 1, !dbg !169
  %93 = ptrtoint i32* %tmp_num to i64, !dbg !170
  call void @_sym_write_memory(i64 %93, i64 4, i8* %92, i1 true), !dbg !170
  %94 = bitcast i32* %tmp_num to i8*, !dbg !170
  call void @__schedule__(i32 60, i32 169, i32 1, i32 1, i8* %94, i32 4), !dbg !170
  store i32 %add, i32* %tmp_num, align 4, !dbg !170
  %95 = ptrtoint i32* %tmp_num to i64, !dbg !171
  %96 = call i8* @_sym_read_memory(i64 %95, i64 4, i1 true), !dbg !171
  %97 = bitcast i32* %tmp_num to i8*, !dbg !171
  call void @__schedule__(i32 61, i32 170, i32 1, i32 0, i8* %97, i32 4), !dbg !171
  %98 = load i32, i32* %tmp_num, align 4, !dbg !171
  %99 = icmp eq i8* null, %96, !dbg !173
  br i1 %99, label %if.else24.split.split.split.split, label %if.else24.split.split.split, !dbg !173

if.else24.split.split.split:                      ; preds = %if.else24.split.split
  %100 = call i8* @_sym_build_integer(i64 64, i8 32), !dbg !173
  %101 = call i8* @_sym_build_signed_greater_equal(i8* %96, i8* %100), !dbg !173
  br label %if.else24.split.split.split.split, !dbg !173

if.else24.split.split.split.split:                ; preds = %if.else24.split.split.split, %if.else24.split.split
  %102 = phi i8* [ null, %if.else24.split.split ], [ %101, %if.else24.split.split.split ], !dbg !173
  %cmp25 = icmp sge i32 %98, 64, !dbg !173
  %103 = icmp eq i8* null, %102, !dbg !174
  br i1 %103, label %if.else24.split.split.split.split.split.split, label %if.else24.split.split.split.split.split, !dbg !174

if.else24.split.split.split.split.split:          ; preds = %if.else24.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %102, i1 %cmp25, i64 114826416, i32 13, i32 1, i32 170), !dbg !174
  br label %if.else24.split.split.split.split.split.split, !dbg !174

if.else24.split.split.split.split.split.split:    ; preds = %if.else24.split.split.split.split.split, %if.else24.split.split.split.split
  br i1 %cmp25, label %if.then26, label %if.end27, !dbg !174

if.then26:                                        ; preds = %if.else24.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809728), !dbg !175
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !175
  call void @__schedule__(i32 62, i32 171, i32 1, i32 1, i8* bitcast (i32* @systemState to i8*), i32 4), !dbg !175
  store i32 0, i32* @systemState, align 4, !dbg !175
  br label %if.end27, !dbg !177

if.end27:                                         ; preds = %if.then26, %if.else24.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809808), !dbg !178
  call void @_sym_write_memory(i64 ptrtoint (i32* @intervalCounter to i64), i64 4, i8* null, i1 true), !dbg !178
  call void @__schedule__(i32 63, i32 173, i32 1, i32 1, i8* bitcast (i32* @intervalCounter to i8*), i32 4), !dbg !178
  store i32 0, i32* @intervalCounter, align 4, !dbg !178
  call void @_sym_write_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i8* null, i1 true), !dbg !179
  call void @__schedule__(i32 64, i32 174, i32 1, i32 1, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !179
  store i32 0, i32* @tickCounter, align 4, !dbg !179
  call void @_sym_write_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i8* null, i1 true), !dbg !180
  call void @__schedule__(i32 65, i32 175, i32 1, i32 1, i8* bitcast (i32* @numberOfRecords to i8*), i32 4), !dbg !180
  store i32 0, i32* @numberOfRecords, align 4, !dbg !180
  %104 = ptrtoint i32* %_startTime to i64, !dbg !181
  %105 = call i8* @_sym_read_memory(i64 %104, i64 4, i1 true), !dbg !181
  %106 = bitcast i32* %_startTime to i8*, !dbg !181
  call void @__schedule__(i32 66, i32 176, i32 1, i32 0, i8* %106, i32 4), !dbg !181
  %107 = load i32, i32* %_startTime, align 4, !dbg !181
  call void @_sym_write_memory(i64 ptrtoint (i32* @startTime to i64), i64 4, i8* %105, i1 true), !dbg !182
  call void @__schedule__(i32 67, i32 176, i32 1, i32 1, i8* bitcast (i32* @startTime to i8*), i32 4), !dbg !182
  store i32 %107, i32* @startTime, align 4, !dbg !182
  %108 = ptrtoint i32* %_interval to i64, !dbg !183
  %109 = call i8* @_sym_read_memory(i64 %108, i64 4, i1 true), !dbg !183
  %110 = bitcast i32* %_interval to i8*, !dbg !183
  call void @__schedule__(i32 68, i32 177, i32 1, i32 0, i8* %110, i32 4), !dbg !183
  %111 = load i32, i32* %_interval, align 4, !dbg !183
  call void @_sym_write_memory(i64 ptrtoint (i32* @interval to i64), i64 4, i8* %109, i1 true), !dbg !184
  call void @__schedule__(i32 69, i32 177, i32 1, i32 1, i8* bitcast (i32* @interval to i8*), i32 4), !dbg !184
  store i32 %111, i32* @interval, align 4, !dbg !184
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !185
  call void @__schedule__(i32 70, i32 178, i32 1, i32 1, i8* bitcast (i32* @systemState to i8*), i32 4), !dbg !185
  store i32 1, i32* @systemState, align 4, !dbg !185
  %112 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i1 true), !dbg !186
  call void @__schedule__(i32 71, i32 180, i32 1, i32 0, i8* bitcast (i32* @numberOfRecords to i8*), i32 4), !dbg !186
  %113 = load i32, i32* @numberOfRecords, align 4, !dbg !186
  %114 = icmp eq i8* null, %112, !dbg !186
  br i1 %114, label %if.end27.split.split, label %if.end27.split, !dbg !186

if.end27.split:                                   ; preds = %if.end27
  %115 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !186
  %116 = call i8* @_sym_build_equal(i8* %112, i8* %115), !dbg !186
  br label %if.end27.split.split, !dbg !186

if.end27.split.split:                             ; preds = %if.end27.split, %if.end27
  %117 = phi i8* [ null, %if.end27 ], [ %116, %if.end27.split ], !dbg !186
  %cmp28 = icmp eq i32 %113, 0, !dbg !186
  %118 = icmp eq i8* null, %117, !dbg !189
  br i1 %118, label %if.end27.split.split.split.split, label %if.end27.split.split.split, !dbg !189

if.end27.split.split.split:                       ; preds = %if.end27.split.split
  call void @_sym_push_path_constraint_schedule(i8* %117, i1 %cmp28, i64 114830832, i32 14, i32 1, i32 180), !dbg !189
  br label %if.end27.split.split.split.split, !dbg !189

if.end27.split.split.split.split:                 ; preds = %if.end27.split.split.split, %if.end27.split.split
  br i1 %cmp28, label %if.then29, label %if.else30, !dbg !189

if.then29:                                        ; preds = %if.end27.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809888), !dbg !189
  br label %if.end31, !dbg !189

if.else30:                                        ; preds = %if.end27.split.split.split.split
  call void @_sym_notify_basic_block(i64 114809968), !dbg !186
  call void @_sym_notify_call(i64 114831232), !dbg !186
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !186
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !186
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !186
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !186
  call void @__dd4av_assert_fail__(i32 180, i32 1), !dbg !186
  call void @_sym_notify_ret(i64 114831232), !dbg !186
  unreachable, !dbg !186

if.end31:                                         ; preds = %if.then29
  call void @_sym_notify_basic_block(i64 114810048), !dbg !190
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !190
  call void @__schedule__(i32 72, i32 185, i32 1, i32 1, i8* bitcast (i32* @sendit to i8*), i32 4), !dbg !190
  store i32 1, i32* @sendit, align 4, !dbg !190
  br label %if.end32

if.end32:                                         ; preds = %if.end31, %if.then23
  call void @_sym_notify_basic_block(i64 114810128), !dbg !191
  br label %if.end33, !dbg !191

if.end33:                                         ; preds = %if.end32, %if.end19.split.split.split.split
  call void @_sym_notify_basic_block(i64 114810208), !dbg !192
  br label %if.end34, !dbg !192

if.end34:                                         ; preds = %if.end33, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 114810288), !dbg !193
  call void @__schedule__(i32 -1, i32 191, i32 1, i32 3, i8* null, i32 -1), !dbg !193
  ret void, !dbg !193
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr3() #0 !dbg !194 {
entry:
  call void @_sym_notify_basic_block(i64 114832080), !dbg !195
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !195
  call void @__schedule__(i32 73, i32 199, i32 2, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !195
  %1 = load i32, i32* @cnt2, align 4, !dbg !195
  %2 = icmp eq i8* null, %0, !dbg !195
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !195

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !195
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !195
  br label %entry.split.split, !dbg !195

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !195
  %inc = add nsw i32 %1, 1, !dbg !195
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %5, i1 true), !dbg !195
  call void @__schedule__(i32 74, i32 199, i32 2, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !195
  store i32 %inc, i32* @cnt2, align 4, !dbg !195
  %6 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i1 true), !dbg !196
  call void @__schedule__(i32 75, i32 200, i32 2, i32 0, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !196
  %7 = load i32, i32* @tickCounter, align 4, !dbg !196
  %8 = icmp eq i8* null, %6, !dbg !196
  br i1 %8, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !196

entry.split.split.split:                          ; preds = %entry.split.split
  %9 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !196
  %10 = call i8* @_sym_build_add(i8* %6, i8* %9), !dbg !196
  br label %entry.split.split.split.split, !dbg !196

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %11 = phi i8* [ null, %entry.split.split ], [ %10, %entry.split.split.split ], !dbg !196
  %inc1 = add nsw i32 %7, 1, !dbg !196
  call void @_sym_write_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i8* %11, i1 true), !dbg !196
  call void @__schedule__(i32 76, i32 200, i32 2, i32 1, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !196
  store i32 %inc1, i32* @tickCounter, align 4, !dbg !196
  %12 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i1 true), !dbg !197
  call void @__schedule__(i32 77, i32 202, i32 2, i32 0, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !197
  %13 = load i32, i32* @tickCounter, align 4, !dbg !197
  %14 = icmp eq i8* null, %12, !dbg !197
  br i1 %14, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !197

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  %15 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !197
  %16 = call i8* @_sym_build_equal(i8* %12, i8* %15), !dbg !197
  br label %entry.split.split.split.split.split.split, !dbg !197

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  %17 = phi i8* [ null, %entry.split.split.split.split ], [ %16, %entry.split.split.split.split.split ], !dbg !197
  %cmp = icmp eq i32 %13, 1, !dbg !197
  %18 = icmp eq i8* null, %17, !dbg !200
  br i1 %18, label %entry.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split, !dbg !200

entry.split.split.split.split.split.split.split:  ; preds = %entry.split.split.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %17, i1 %cmp, i64 114839760, i32 15, i32 2, i32 202), !dbg !200
  br label %entry.split.split.split.split.split.split.split.split, !dbg !200

entry.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split
  br i1 %cmp, label %if.then, label %if.else, !dbg !200

if.then:                                          ; preds = %entry.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114803280), !dbg !200
  br label %if.end, !dbg !200

if.else:                                          ; preds = %entry.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114803360), !dbg !197
  call void @_sym_notify_call(i64 114840160), !dbg !197
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !197
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !197
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !197
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !197
  call void @__dd4av_assert_fail__(i32 202, i32 2), !dbg !197
  call void @_sym_notify_ret(i64 114840160), !dbg !197
  unreachable, !dbg !197

if.end:                                           ; preds = %if.then
  call void @_sym_notify_basic_block(i64 114803440), !dbg !201
  call void @__schedule__(i32 -1, i32 208, i32 2, i32 3, i8* null, i32 -1), !dbg !201
  ret void, !dbg !201
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !202 {
entry:
  call void @_sym_notify_basic_block(i64 114840384), !dbg !203
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !203
  store i32 0, i32* @systemState, align 4, !dbg !203
  ret void, !dbg !204
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !205 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 0, i32* @systemState, align 4, !dbg !208
  ret i32 0, !dbg !209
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
  store i32 0, i32* @systemState, align 4
  store i32 0, i32* @numberOfRecords, align 4
  store i32 0, i32* @intervalCounter, align 4
  store i32 0, i32* @tickCounter, align 4
  store i32 0, i32* @startTime, align 4
  store i32 0, i32* @interval, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @records, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @cmd, align 4
  store i32 0, i32* @rspStatus, align 4
  store i32 0, i32* @decodingStatus, align 4
  store i32 0, i32* @sendit, align 4
  store i32 0, i32* @cnt2, align 4
  store [64 x i32] zeroinitializer, [64 x i32]* @msgBuffer, align 4
  ret void
}

declare void @__dd4av_assert_fail__(i32, i32)

declare void @__schedule__(i32, i32, i32, i32, i8*, i32)

attributes #0 = { noinline nounwind optnone uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { noreturn nounwind "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!40, !41, !42}
!llvm.ident = !{!43}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "systemState", scope: !2, file: !3, line: 28, type: !8, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "logger3.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AS_NI/logger3")
!4 = !{}
!5 = !{!6, !9, !11, !16, !18, !20, !22, !24, !26, !28, !0, !30, !32, !34, !36, !38}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression())
!7 = distinct !DIGlobalVariable(name: "numberOfRecords", scope: !2, file: !3, line: 10, type: !8, isLocal: false, isDefinition: true)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "records", scope: !2, file: !3, line: 12, type: !8, isLocal: false, isDefinition: true)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "msgBuffer", scope: !2, file: !3, line: 15, type: !13, isLocal: false, isDefinition: true)
!13 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 2048, elements: !14)
!14 = !{!15}
!15 = !DISubrange(count: 64)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression())
!17 = distinct !DIGlobalVariable(name: "intervalCounter", scope: !2, file: !3, line: 17, type: !8, isLocal: false, isDefinition: true)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(name: "tickCounter", scope: !2, file: !3, line: 18, type: !8, isLocal: false, isDefinition: true)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(name: "interval", scope: !2, file: !3, line: 19, type: !8, isLocal: false, isDefinition: true)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(name: "startTime", scope: !2, file: !3, line: 20, type: !8, isLocal: false, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "decodingStatus", scope: !2, file: !3, line: 21, type: !8, isLocal: false, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(name: "cmd", scope: !2, file: !3, line: 23, type: !8, isLocal: false, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(name: "sendit", scope: !2, file: !3, line: 24, type: !8, isLocal: false, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(name: "rspStatus", scope: !2, file: !3, line: 29, type: !8, isLocal: false, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 54, type: !8, isLocal: false, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 54, type: !8, isLocal: false, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 54, type: !8, isLocal: false, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "cnt4", scope: !2, file: !3, line: 54, type: !8, isLocal: false, isDefinition: true)
!40 = !{i32 7, !"Dwarf Version", i32 4}
!41 = !{i32 2, !"Debug Info Version", i32 3}
!42 = !{i32 1, !"wchar_size", i32 4}
!43 = !{!"clang version 12.0.1"}
!44 = distinct !DISubprogram(name: "stop", scope: !3, file: !3, line: 56, type: !45, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!45 = !DISubroutineType(types: !46)
!46 = !{null}
!47 = !DILocation(line: 59, column: 17, scope: !44)
!48 = !DILocation(line: 60, column: 1, scope: !44)
!49 = distinct !DISubprogram(name: "start", scope: !3, file: !3, line: 62, type: !50, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!50 = !DISubroutineType(types: !51)
!51 = !{null, !8, !8}
!52 = !DILocalVariable(name: "_startTime", arg: 1, scope: !49, file: !3, line: 62, type: !8)
!53 = !DILocation(line: 62, column: 16, scope: !49)
!54 = !DILocalVariable(name: "_interval", arg: 2, scope: !49, file: !3, line: 62, type: !8)
!55 = !DILocation(line: 62, column: 32, scope: !49)
!56 = !DILocation(line: 64, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !49, file: !3, line: 64, column: 9)
!58 = !DILocation(line: 64, column: 24, scope: !57)
!59 = !DILocation(line: 64, column: 27, scope: !57)
!60 = !DILocation(line: 64, column: 9, scope: !49)
!61 = !DILocation(line: 66, column: 21, scope: !62)
!62 = distinct !DILexicalBlock(scope: !57, file: !3, line: 64, column: 34)
!63 = !DILocation(line: 67, column: 5, scope: !62)
!64 = !DILocation(line: 68, column: 21, scope: !49)
!65 = !DILocation(line: 69, column: 17, scope: !49)
!66 = !DILocation(line: 70, column: 21, scope: !49)
!67 = !DILocation(line: 71, column: 17, scope: !49)
!68 = !DILocation(line: 71, column: 15, scope: !49)
!69 = !DILocation(line: 72, column: 16, scope: !49)
!70 = !DILocation(line: 72, column: 14, scope: !49)
!71 = !DILocation(line: 73, column: 17, scope: !49)
!72 = !DILocation(line: 76, column: 1, scope: !49)
!73 = distinct !DISubprogram(name: "task_main", scope: !3, file: !3, line: 80, type: !45, scopeLine: 81, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!74 = !DILocation(line: 86, column: 13, scope: !73)
!75 = !DILocation(line: 87, column: 31, scope: !73)
!76 = !DILocation(line: 87, column: 13, scope: !73)
!77 = !DILocation(line: 88, column: 28, scope: !73)
!78 = !DILocation(line: 88, column: 13, scope: !73)
!79 = !DILocation(line: 90, column: 13, scope: !73)
!80 = !DILocation(line: 92, column: 10, scope: !81)
!81 = distinct !DILexicalBlock(scope: !82, file: !3, line: 92, column: 10)
!82 = distinct !DILexicalBlock(scope: !73, file: !3, line: 92, column: 10)
!83 = !DILocation(line: 92, column: 10, scope: !82)
!84 = !DILocation(line: 96, column: 24, scope: !73)
!85 = !DILocation(line: 98, column: 19, scope: !73)
!86 = !DILocation(line: 98, column: 17, scope: !73)
!87 = !DILocation(line: 99, column: 24, scope: !73)
!88 = !DILocation(line: 101, column: 1, scope: !73)
!89 = distinct !DISubprogram(name: "isr1", scope: !3, file: !3, line: 106, type: !45, scopeLine: 107, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!90 = !DILocation(line: 111, column: 21, scope: !89)
!91 = !DILocation(line: 113, column: 9, scope: !92)
!92 = distinct !DILexicalBlock(scope: !93, file: !3, line: 113, column: 9)
!93 = distinct !DILexicalBlock(scope: !89, file: !3, line: 113, column: 9)
!94 = !DILocation(line: 113, column: 9, scope: !93)
!95 = !DILocation(line: 117, column: 13, scope: !89)
!96 = !DILocation(line: 120, column: 1, scope: !89)
!97 = distinct !DISubprogram(name: "isr2", scope: !3, file: !3, line: 124, type: !45, scopeLine: 125, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!98 = !DILocation(line: 129, column: 13, scope: !97)
!99 = !DILocation(line: 132, column: 13, scope: !97)
!100 = !DILocation(line: 133, column: 13, scope: !97)
!101 = !DILocation(line: 136, column: 13, scope: !97)
!102 = !DILocation(line: 138, column: 19, scope: !97)
!103 = !DILocation(line: 139, column: 24, scope: !97)
!104 = !DILocation(line: 141, column: 12, scope: !105)
!105 = distinct !DILexicalBlock(scope: !97, file: !3, line: 141, column: 12)
!106 = !DILocation(line: 141, column: 15, scope: !105)
!107 = !DILocation(line: 141, column: 19, scope: !105)
!108 = !DILocation(line: 141, column: 22, scope: !105)
!109 = !DILocation(line: 141, column: 25, scope: !105)
!110 = !DILocation(line: 141, column: 29, scope: !105)
!111 = !DILocation(line: 142, column: 17, scope: !105)
!112 = !DILocation(line: 142, column: 20, scope: !105)
!113 = !DILocation(line: 142, column: 24, scope: !105)
!114 = !DILocation(line: 142, column: 27, scope: !105)
!115 = !DILocation(line: 142, column: 30, scope: !105)
!116 = !DILocation(line: 141, column: 12, scope: !97)
!117 = !DILocation(line: 143, column: 28, scope: !118)
!118 = distinct !DILexicalBlock(scope: !105, file: !3, line: 142, column: 35)
!119 = !DILocation(line: 144, column: 9, scope: !118)
!120 = !DILocation(line: 146, column: 13, scope: !121)
!121 = distinct !DILexicalBlock(scope: !97, file: !3, line: 146, column: 13)
!122 = !DILocation(line: 146, column: 23, scope: !121)
!123 = !DILocation(line: 146, column: 13, scope: !97)
!124 = !DILocation(line: 147, column: 17, scope: !125)
!125 = distinct !DILexicalBlock(scope: !126, file: !3, line: 147, column: 17)
!126 = distinct !DILexicalBlock(scope: !121, file: !3, line: 146, column: 29)
!127 = !DILocation(line: 147, column: 21, scope: !125)
!128 = !DILocation(line: 147, column: 17, scope: !126)
!129 = !DILocation(line: 148, column: 21, scope: !130)
!130 = distinct !DILexicalBlock(scope: !131, file: !3, line: 148, column: 21)
!131 = distinct !DILexicalBlock(scope: !125, file: !3, line: 147, column: 27)
!132 = !DILocation(line: 148, column: 33, scope: !130)
!133 = !DILocation(line: 148, column: 21, scope: !131)
!134 = !DILocation(line: 149, column: 31, scope: !135)
!135 = distinct !DILexicalBlock(scope: !130, file: !3, line: 148, column: 39)
!136 = !DILocation(line: 150, column: 17, scope: !135)
!137 = !DILocation(line: 152, column: 33, scope: !138)
!138 = distinct !DILexicalBlock(scope: !130, file: !3, line: 150, column: 24)
!139 = !DILocation(line: 155, column: 24, scope: !131)
!140 = !DILocation(line: 156, column: 13, scope: !131)
!141 = !DILocation(line: 157, column: 17, scope: !142)
!142 = distinct !DILexicalBlock(scope: !126, file: !3, line: 157, column: 17)
!143 = !DILocation(line: 157, column: 21, scope: !142)
!144 = !DILocation(line: 157, column: 17, scope: !126)
!145 = !DILocation(line: 159, column: 23, scope: !146)
!146 = distinct !DILexicalBlock(scope: !142, file: !3, line: 157, column: 27)
!147 = !DILocation(line: 160, column: 13, scope: !146)
!148 = !DILocation(line: 161, column: 17, scope: !149)
!149 = distinct !DILexicalBlock(scope: !126, file: !3, line: 161, column: 17)
!150 = !DILocation(line: 161, column: 21, scope: !149)
!151 = !DILocation(line: 161, column: 17, scope: !126)
!152 = !DILocation(line: 163, column: 23, scope: !153)
!153 = distinct !DILexicalBlock(scope: !149, file: !3, line: 161, column: 27)
!154 = !DILocation(line: 164, column: 13, scope: !153)
!155 = !DILocation(line: 165, column: 17, scope: !156)
!156 = distinct !DILexicalBlock(scope: !126, file: !3, line: 165, column: 17)
!157 = !DILocation(line: 165, column: 21, scope: !156)
!158 = !DILocation(line: 165, column: 17, scope: !126)
!159 = !DILocation(line: 166, column: 21, scope: !160)
!160 = distinct !DILexicalBlock(scope: !161, file: !3, line: 166, column: 21)
!161 = distinct !DILexicalBlock(scope: !156, file: !3, line: 165, column: 27)
!162 = !DILocation(line: 166, column: 33, scope: !160)
!163 = !DILocation(line: 166, column: 21, scope: !161)
!164 = !DILocation(line: 167, column: 31, scope: !165)
!165 = distinct !DILexicalBlock(scope: !160, file: !3, line: 166, column: 39)
!166 = !DILocation(line: 168, column: 17, scope: !165)
!167 = !DILocation(line: 169, column: 35, scope: !168)
!168 = distinct !DILexicalBlock(scope: !160, file: !3, line: 168, column: 24)
!169 = !DILocation(line: 169, column: 51, scope: !168)
!170 = !DILocation(line: 169, column: 25, scope: !168)
!171 = !DILocation(line: 170, column: 25, scope: !172)
!172 = distinct !DILexicalBlock(scope: !168, file: !3, line: 170, column: 25)
!173 = !DILocation(line: 170, column: 33, scope: !172)
!174 = !DILocation(line: 170, column: 25, scope: !168)
!175 = !DILocation(line: 171, column: 37, scope: !176)
!176 = distinct !DILexicalBlock(scope: !172, file: !3, line: 170, column: 40)
!177 = !DILocation(line: 172, column: 21, scope: !176)
!178 = !DILocation(line: 173, column: 37, scope: !168)
!179 = !DILocation(line: 174, column: 33, scope: !168)
!180 = !DILocation(line: 175, column: 37, scope: !168)
!181 = !DILocation(line: 176, column: 33, scope: !168)
!182 = !DILocation(line: 176, column: 31, scope: !168)
!183 = !DILocation(line: 177, column: 32, scope: !168)
!184 = !DILocation(line: 177, column: 30, scope: !168)
!185 = !DILocation(line: 178, column: 33, scope: !168)
!186 = !DILocation(line: 180, column: 21, scope: !187)
!187 = distinct !DILexicalBlock(scope: !188, file: !3, line: 180, column: 21)
!188 = distinct !DILexicalBlock(scope: !168, file: !3, line: 180, column: 21)
!189 = !DILocation(line: 180, column: 21, scope: !188)
!190 = !DILocation(line: 185, column: 28, scope: !168)
!191 = !DILocation(line: 188, column: 13, scope: !161)
!192 = !DILocation(line: 189, column: 9, scope: !126)
!193 = !DILocation(line: 191, column: 1, scope: !97)
!194 = distinct !DISubprogram(name: "isr3", scope: !3, file: !3, line: 196, type: !45, scopeLine: 197, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!195 = !DILocation(line: 199, column: 13, scope: !194)
!196 = !DILocation(line: 200, column: 20, scope: !194)
!197 = !DILocation(line: 202, column: 10, scope: !198)
!198 = distinct !DILexicalBlock(scope: !199, file: !3, line: 202, column: 10)
!199 = distinct !DILexicalBlock(scope: !194, file: !3, line: 202, column: 10)
!200 = !DILocation(line: 202, column: 10, scope: !199)
!201 = !DILocation(line: 208, column: 1, scope: !194)
!202 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 209, type: !45, scopeLine: 209, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!203 = !DILocation(line: 210, column: 13, scope: !202)
!204 = !DILocation(line: 211, column: 1, scope: !202)
!205 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 212, type: !206, scopeLine: 212, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!206 = !DISubroutineType(types: !207)
!207 = !{!8}
!208 = !DILocation(line: 213, column: 17, scope: !205)
!209 = !DILocation(line: 223, column: 5, scope: !205)
