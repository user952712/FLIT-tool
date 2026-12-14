; ModuleID = 'module_2_logger2.ll'
source_filename = "logger2.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@systemState = dso_local global i32 0, align 4, !dbg !0
@numberOfRecords = dso_local global i32 0, align 4, !dbg !6
@intervalCounter = dso_local global i32 0, align 4, !dbg !16
@tickCounter = dso_local global i32 0, align 4, !dbg !18
@startTime = dso_local global i32 0, align 4, !dbg !22
@interval = dso_local global i32 0, align 4, !dbg !20
@cnt1 = dso_local global i32 0, align 4, !dbg !32
@records = dso_local global [64 x i32] zeroinitializer, align 16, !dbg !9
@cnt2 = dso_local global i32 0, align 4, !dbg !34
@cnt3 = dso_local global i32 0, align 4, !dbg !36
@cmd = dso_local global i32 0, align 4, !dbg !26
@rspStatus = dso_local global i32 0, align 4, !dbg !30
@decodingStatus = dso_local global i32 0, align 4, !dbg !24
@sendit = dso_local global i32 0, align 4, !dbg !28
@msgBuffer = dso_local global [64 x i32] zeroinitializer, align 16, !dbg !14
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [3 x void ()*] [void ()* @task_communicate, void ()* @task_measure1, void ()* @task_measure2]
@__thread_functions__ = constant void ()** getelementptr inbounds ([3 x void ()*], [3 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 3
@__thread_priorities_internal_array = private constant [3 x i32] [i32 3, i32 5, i32 2]
@__thread_priorities__ = constant i32* getelementptr inbounds ([3 x i32], [3 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stop() #0 !dbg !42 {
entry:
  store i32 0, i32* @systemState, align 4, !dbg !45
  ret void, !dbg !46
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @start(i32 %_startTime, i32 %_interval) #0 !dbg !47 {
entry:
  %_startTime.addr = alloca i32, align 4
  %_interval.addr = alloca i32, align 4
  store i32 %_startTime, i32* %_startTime.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %_startTime.addr, metadata !50, metadata !DIExpression()), !dbg !51
  store i32 %_interval, i32* %_interval.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %_interval.addr, metadata !52, metadata !DIExpression()), !dbg !53
  %0 = load i32, i32* @numberOfRecords, align 4, !dbg !54
  %add = add nsw i32 %0, 1, !dbg !56
  %cmp = icmp sge i32 %add, 64, !dbg !57
  br i1 %cmp, label %if.then, label %if.end, !dbg !58

if.then:                                          ; preds = %entry
  store i32 0, i32* @systemState, align 4, !dbg !59
  br label %if.end, !dbg !61

if.end:                                           ; preds = %if.then, %entry
  store i32 0, i32* @intervalCounter, align 4, !dbg !62
  store i32 0, i32* @tickCounter, align 4, !dbg !63
  store i32 0, i32* @numberOfRecords, align 4, !dbg !64
  %1 = load i32, i32* %_startTime.addr, align 4, !dbg !65
  store i32 %1, i32* @startTime, align 4, !dbg !66
  %2 = load i32, i32* %_interval.addr, align 4, !dbg !67
  store i32 %2, i32* @interval, align 4, !dbg !68
  store i32 1, i32* @systemState, align 4, !dbg !69
  ret void, !dbg !70
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_measure1() #0 !dbg !71 {
entry:
  call void @_sym_notify_basic_block(i64 114762176)
  %tmp_tickCounter = alloca i32, align 4
  %tmp_interval = alloca i32, align 4
  %value = alloca i32, align 4
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !72
  call void @__schedule__(i32 13, i32 80, i32 1, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !72
  %1 = load i32, i32* @cnt1, align 4, !dbg !72
  %2 = icmp eq i8* null, %0, !dbg !72
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !72

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !72
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !72
  br label %entry.split.split, !dbg !72

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !72
  %inc = add nsw i32 %1, 1, !dbg !72
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %5, i1 true), !dbg !72
  call void @__schedule__(i32 14, i32 80, i32 1, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !72
  store i32 %inc, i32* @cnt1, align 4, !dbg !72
  %6 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i1 true), !dbg !73
  call void @__schedule__(i32 15, i32 81, i32 1, i32 0, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !73
  %7 = load i32, i32* @tickCounter, align 4, !dbg !73
  %8 = icmp eq i8* null, %6, !dbg !73
  br i1 %8, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !73

entry.split.split.split:                          ; preds = %entry.split.split
  %9 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !73
  %10 = call i8* @_sym_build_add(i8* %6, i8* %9), !dbg !73
  br label %entry.split.split.split.split, !dbg !73

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %11 = phi i8* [ null, %entry.split.split ], [ %10, %entry.split.split.split ], !dbg !73
  %inc1 = add nsw i32 %7, 1, !dbg !73
  call void @_sym_write_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i8* %11, i1 true), !dbg !73
  call void @__schedule__(i32 16, i32 81, i32 1, i32 1, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !73
  store i32 %inc1, i32* @tickCounter, align 4, !dbg !73
  %12 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i1 true), !dbg !74
  call void @__schedule__(i32 17, i32 82, i32 1, i32 0, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !74
  %13 = load i32, i32* @tickCounter, align 4, !dbg !74
  %14 = ptrtoint i32* %tmp_tickCounter to i64, !dbg !75
  call void @_sym_write_memory(i64 %14, i64 4, i8* %12, i1 true), !dbg !75
  %15 = bitcast i32* %tmp_tickCounter to i8*, !dbg !75
  call void @__schedule__(i32 18, i32 82, i32 1, i32 1, i8* %15, i32 4), !dbg !75
  store i32 %13, i32* %tmp_tickCounter, align 4, !dbg !75
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @interval to i64), i64 4, i1 true), !dbg !76
  call void @__schedule__(i32 19, i32 83, i32 1, i32 0, i8* bitcast (i32* @interval to i8*), i32 4), !dbg !76
  %17 = load i32, i32* @interval, align 4, !dbg !76
  %18 = ptrtoint i32* %tmp_interval to i64, !dbg !77
  call void @_sym_write_memory(i64 %18, i64 4, i8* %16, i1 true), !dbg !77
  %19 = bitcast i32* %tmp_interval to i8*, !dbg !77
  call void @__schedule__(i32 20, i32 83, i32 1, i32 1, i8* %19, i32 4), !dbg !77
  store i32 %17, i32* %tmp_interval, align 4, !dbg !77
  %20 = ptrtoint i32* %value to i64, !dbg !78
  call void @_sym_write_memory(i64 %20, i64 4, i8* null, i1 true), !dbg !78
  %21 = bitcast i32* %value to i8*, !dbg !78
  call void @__schedule__(i32 21, i32 85, i32 1, i32 1, i8* %21, i32 4), !dbg !78
  store i32 1, i32* %value, align 4, !dbg !78
  call void @_sym_write_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i8* null, i1 true), !dbg !79
  call void @__schedule__(i32 22, i32 86, i32 1, i32 1, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !79
  store i32 0, i32* @tickCounter, align 4, !dbg !79
  %22 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @intervalCounter to i64), i64 4, i1 true), !dbg !80
  call void @__schedule__(i32 23, i32 89, i32 1, i32 0, i8* bitcast (i32* @intervalCounter to i8*), i32 4), !dbg !80
  %23 = load i32, i32* @intervalCounter, align 4, !dbg !80
  %24 = icmp eq i8* null, %22, !dbg !80
  br i1 %24, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !80

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  %25 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !80
  %26 = call i8* @_sym_build_add(i8* %22, i8* %25), !dbg !80
  br label %entry.split.split.split.split.split.split, !dbg !80

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  %27 = phi i8* [ null, %entry.split.split.split.split ], [ %26, %entry.split.split.split.split.split ], !dbg !80
  %inc2 = add nsw i32 %23, 1, !dbg !80
  call void @_sym_write_memory(i64 ptrtoint (i32* @intervalCounter to i64), i64 4, i8* %27, i1 true), !dbg !80
  call void @__schedule__(i32 24, i32 89, i32 1, i32 1, i8* bitcast (i32* @intervalCounter to i8*), i32 4), !dbg !80
  store i32 %inc2, i32* @intervalCounter, align 4, !dbg !80
  %28 = ptrtoint i32* %value to i64, !dbg !81
  %29 = call i8* @_sym_read_memory(i64 %28, i64 4, i1 true), !dbg !81
  %30 = bitcast i32* %value to i8*, !dbg !81
  call void @__schedule__(i32 25, i32 90, i32 1, i32 0, i8* %30, i32 4), !dbg !81
  %31 = load i32, i32* %value, align 4, !dbg !81
  %32 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i1 true), !dbg !82
  call void @__schedule__(i32 26, i32 90, i32 1, i32 0, i8* bitcast (i32* @numberOfRecords to i8*), i32 4), !dbg !82
  %33 = load i32, i32* @numberOfRecords, align 4, !dbg !82
  %34 = icmp eq i8* null, %32, !dbg !83
  br i1 %34, label %entry.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split, !dbg !83

entry.split.split.split.split.split.split.split:  ; preds = %entry.split.split.split.split.split.split
  %35 = call i8* @_sym_build_sext(i8* %32, i8 32), !dbg !83
  br label %entry.split.split.split.split.split.split.split.split, !dbg !83

entry.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split
  %36 = phi i8* [ null, %entry.split.split.split.split.split.split ], [ %35, %entry.split.split.split.split.split.split.split ], !dbg !83
  %idxprom = sext i32 %33 to i64, !dbg !83
  %37 = icmp eq i8* null, %36, !dbg !83
  br i1 %37, label %entry.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split, !dbg !83

entry.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split
  %38 = call i8* @_sym_build_integer(i64 4, i8 64), !dbg !83
  %39 = call i8* @_sym_build_integer(i64 ptrtoint ([64 x i32]* @records to i64), i8 64), !dbg !83
  %40 = call i8* @_sym_build_mul(i8* %36, i8* %38), !dbg !83
  %41 = call i8* @_sym_build_add(i8* %40, i8* %39), !dbg !83
  br label %entry.split.split.split.split.split.split.split.split.split.split, !dbg !83

entry.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split.split.split
  %42 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split ], [ %41, %entry.split.split.split.split.split.split.split.split.split ], !dbg !83
  %arrayidx = getelementptr inbounds [64 x i32], [64 x i32]* @records, i64 0, i64 %idxprom, !dbg !83
  %43 = ptrtoint i32* %arrayidx to i64, !dbg !84
  %44 = icmp eq i8* null, %42, !dbg !84
  br i1 %44, label %entry.split.split.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split.split.split, !dbg !84

entry.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split
  %45 = call i8* @_sym_build_integer(i64 %43, i8 64), !dbg !84
  %46 = call i8* @_sym_build_equal(i8* %42, i8* %45), !dbg !84
  call void @_sym_push_path_constraint(i8* %46, i1 true, i64 114691344), !dbg !84
  br label %entry.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !84

entry.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split.split.split.split.split
  %47 = ptrtoint i32* %arrayidx to i64, !dbg !84
  call void @_sym_write_memory(i64 %47, i64 4, i8* %29, i1 true), !dbg !84
  %48 = bitcast i32* %arrayidx to i8*, !dbg !84
  call void @__schedule__(i32 27, i32 90, i32 1, i32 1, i8* %48, i32 4), !dbg !84
  store i32 %31, i32* %arrayidx, align 4, !dbg !84
  %49 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i1 true), !dbg !85
  call void @__schedule__(i32 28, i32 92, i32 1, i32 0, i8* bitcast (i32* @numberOfRecords to i8*), i32 4), !dbg !85
  %50 = load i32, i32* @numberOfRecords, align 4, !dbg !85
  %51 = icmp eq i8* null, %49, !dbg !85
  br i1 %51, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !85

entry.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split
  %52 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !85
  %53 = call i8* @_sym_build_add(i8* %49, i8* %52), !dbg !85
  br label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !85

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split.split.split.split.split.split.split
  %54 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split.split.split.split.split ], [ %53, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split ], !dbg !85
  %inc3 = add nsw i32 %50, 1, !dbg !85
  call void @_sym_write_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i8* %54, i1 true), !dbg !85
  call void @__schedule__(i32 29, i32 92, i32 1, i32 1, i8* bitcast (i32* @numberOfRecords to i8*), i32 4), !dbg !85
  store i32 %inc3, i32* @numberOfRecords, align 4, !dbg !85
  call void @__schedule__(i32 -1, i32 94, i32 1, i32 3, i8* null, i32 -1), !dbg !86
  ret void, !dbg !86
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_measure2() #0 !dbg !87 {
entry:
  call void @_sym_notify_basic_block(i64 114770048), !dbg !88
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !88
  call void @__schedule__(i32 30, i32 99, i32 2, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !88
  %1 = load i32, i32* @cnt2, align 4, !dbg !88
  %2 = icmp eq i8* null, %0, !dbg !88
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !88

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !88
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !88
  br label %entry.split.split, !dbg !88

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !88
  %inc = add nsw i32 %1, 1, !dbg !88
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %5, i1 true), !dbg !88
  call void @__schedule__(i32 31, i32 99, i32 2, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !88
  store i32 %inc, i32* @cnt2, align 4, !dbg !88
  call void @_sym_write_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i8* null, i1 true), !dbg !89
  call void @__schedule__(i32 32, i32 100, i32 2, i32 1, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !89
  store i32 0, i32* @tickCounter, align 4, !dbg !89
  %6 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i1 true), !dbg !90
  call void @__schedule__(i32 33, i32 101, i32 2, i32 0, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !90
  %7 = load i32, i32* @tickCounter, align 4, !dbg !90
  %8 = icmp eq i8* null, %6, !dbg !92
  br i1 %8, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !92

entry.split.split.split:                          ; preds = %entry.split.split
  %9 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !92
  %10 = call i8* @_sym_build_equal(i8* %6, i8* %9), !dbg !92
  br label %entry.split.split.split.split, !dbg !92

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %11 = phi i8* [ null, %entry.split.split ], [ %10, %entry.split.split.split ], !dbg !92
  %cmp = icmp eq i32 %7, 0, !dbg !92
  %12 = icmp eq i8* null, %11, !dbg !93
  br i1 %12, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !93

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %11, i1 %cmp, i64 114772304, i32 0, i32 2, i32 101), !dbg !93
  br label %entry.split.split.split.split.split.split, !dbg !93

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !93

if.then:                                          ; preds = %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114770736), !dbg !94
  br label %if.end, !dbg !94

if.end:                                           ; preds = %if.then, %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114770816), !dbg !96
  call void @__schedule__(i32 -1, i32 108, i32 2, i32 3, i8* null, i32 -1), !dbg !96
  ret void, !dbg !96
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_communicate() #0 !dbg !97 {
entry:
  call void @_sym_notify_basic_block(i64 114772640)
  %_startTime = alloca i32, align 4
  %_interval = alloca i32, align 4
  %tmp_num = alloca i32, align 4
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !98
  call void @__schedule__(i32 34, i32 113, i32 0, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !98
  %1 = load i32, i32* @cnt3, align 4, !dbg !98
  %2 = icmp eq i8* null, %0, !dbg !98
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !98

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !98
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !98
  br label %entry.split.split, !dbg !98

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !98
  %inc = add nsw i32 %1, 1, !dbg !98
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %5, i1 true), !dbg !98
  call void @__schedule__(i32 35, i32 113, i32 0, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !98
  store i32 %inc, i32* @cnt3, align 4, !dbg !98
  %6 = ptrtoint i32* %_startTime to i64, !dbg !99
  call void @_sym_write_memory(i64 %6, i64 4, i8* null, i1 true), !dbg !99
  %7 = bitcast i32* %_startTime to i8*, !dbg !99
  call void @__schedule__(i32 36, i32 116, i32 0, i32 1, i8* %7, i32 4), !dbg !99
  store i32 1, i32* %_startTime, align 4, !dbg !99
  %8 = ptrtoint i32* %_interval to i64, !dbg !100
  call void @_sym_write_memory(i64 %8, i64 4, i8* null, i1 true), !dbg !100
  %9 = bitcast i32* %_interval to i8*, !dbg !100
  call void @__schedule__(i32 37, i32 117, i32 0, i32 1, i8* %9, i32 4), !dbg !100
  store i32 1, i32* %_interval, align 4, !dbg !100
  call void @_sym_notify_call(i64 114900736), !dbg !101
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !101
  call void @_sym_set_return_expression(i8* null), !dbg !101
  %10 = call i32 @getchar_symbolized_fixed(i32 1), !dbg !101
  call void @_sym_notify_ret(i64 114900736), !dbg !102
  %11 = call i8* @_sym_get_return_expression(), !dbg !102
  call void @_sym_write_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i8* %11, i1 true), !dbg !102
  call void @__schedule__(i32 38, i32 120, i32 0, i32 1, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !102
  store i32 %10, i32* @cmd, align 4, !dbg !102
  call void @_sym_notify_call(i64 114900576), !dbg !103
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !103
  call void @_sym_set_return_expression(i8* null), !dbg !103
  %12 = call i32 @getchar_symbolized_fixed(i32 0), !dbg !103
  call void @_sym_notify_ret(i64 114900576), !dbg !104
  %13 = call i8* @_sym_get_return_expression(), !dbg !104
  call void @_sym_write_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i8* %13, i1 true), !dbg !104
  call void @__schedule__(i32 39, i32 122, i32 0, i32 1, i8* bitcast (i32* @rspStatus to i8*), i32 4), !dbg !104
  store i32 %12, i32* @rspStatus, align 4, !dbg !104
  call void @_sym_write_memory(i64 ptrtoint (i32* @decodingStatus to i64), i64 4, i8* null, i1 true), !dbg !105
  call void @__schedule__(i32 40, i32 123, i32 0, i32 1, i8* bitcast (i32* @decodingStatus to i8*), i32 4), !dbg !105
  store i32 0, i32* @decodingStatus, align 4, !dbg !105
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !106
  call void @__schedule__(i32 41, i32 125, i32 0, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !106
  %15 = load i32, i32* @cmd, align 4, !dbg !106
  %16 = icmp eq i8* null, %14, !dbg !108
  br i1 %16, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !108

entry.split.split.split:                          ; preds = %entry.split.split
  %17 = call i8* @_sym_build_integer(i64 2, i8 32), !dbg !108
  %18 = call i8* @_sym_build_equal(i8* %14, i8* %17), !dbg !108
  br label %entry.split.split.split.split, !dbg !108

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %19 = phi i8* [ null, %entry.split.split ], [ %18, %entry.split.split.split ], !dbg !108
  %cmp = icmp eq i32 %15, 2, !dbg !108
  %20 = icmp eq i8* null, %19, !dbg !109
  br i1 %20, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !109

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %19, i1 %cmp, i64 114782848, i32 1, i32 0, i32 125), !dbg !109
  br label %entry.split.split.split.split.split.split, !dbg !109

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !109

lor.lhs.false:                                    ; preds = %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114775184), !dbg !110
  %21 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !110
  call void @__schedule__(i32 42, i32 125, i32 0, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !110
  %22 = load i32, i32* @cmd, align 4, !dbg !110
  %23 = icmp eq i8* null, %21, !dbg !111
  br i1 %23, label %lor.lhs.false.split.split, label %lor.lhs.false.split, !dbg !111

lor.lhs.false.split:                              ; preds = %lor.lhs.false
  %24 = call i8* @_sym_build_integer(i64 3, i8 32), !dbg !111
  %25 = call i8* @_sym_build_equal(i8* %21, i8* %24), !dbg !111
  br label %lor.lhs.false.split.split, !dbg !111

lor.lhs.false.split.split:                        ; preds = %lor.lhs.false.split, %lor.lhs.false
  %26 = phi i8* [ null, %lor.lhs.false ], [ %25, %lor.lhs.false.split ], !dbg !111
  %cmp2 = icmp eq i32 %22, 3, !dbg !111
  %27 = icmp eq i8* null, %26, !dbg !112
  br i1 %27, label %lor.lhs.false.split.split.split.split, label %lor.lhs.false.split.split.split, !dbg !112

lor.lhs.false.split.split.split:                  ; preds = %lor.lhs.false.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp2, i64 114783424, i32 2, i32 0, i32 125), !dbg !112
  br label %lor.lhs.false.split.split.split.split, !dbg !112

lor.lhs.false.split.split.split.split:            ; preds = %lor.lhs.false.split.split.split, %lor.lhs.false.split.split
  br i1 %cmp2, label %if.then, label %lor.lhs.false3, !dbg !112

lor.lhs.false3:                                   ; preds = %lor.lhs.false.split.split.split.split
  call void @_sym_notify_basic_block(i64 114775264), !dbg !113
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !113
  call void @__schedule__(i32 43, i32 126, i32 0, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !113
  %29 = load i32, i32* @cmd, align 4, !dbg !113
  %30 = icmp eq i8* null, %28, !dbg !114
  br i1 %30, label %lor.lhs.false3.split.split, label %lor.lhs.false3.split, !dbg !114

lor.lhs.false3.split:                             ; preds = %lor.lhs.false3
  %31 = call i8* @_sym_build_integer(i64 4, i8 32), !dbg !114
  %32 = call i8* @_sym_build_equal(i8* %28, i8* %31), !dbg !114
  br label %lor.lhs.false3.split.split, !dbg !114

lor.lhs.false3.split.split:                       ; preds = %lor.lhs.false3.split, %lor.lhs.false3
  %33 = phi i8* [ null, %lor.lhs.false3 ], [ %32, %lor.lhs.false3.split ], !dbg !114
  %cmp4 = icmp eq i32 %29, 4, !dbg !114
  %34 = icmp eq i8* null, %33, !dbg !115
  br i1 %34, label %lor.lhs.false3.split.split.split.split, label %lor.lhs.false3.split.split.split, !dbg !115

lor.lhs.false3.split.split.split:                 ; preds = %lor.lhs.false3.split.split
  call void @_sym_push_path_constraint_schedule(i8* %33, i1 %cmp4, i64 114784000, i32 3, i32 0, i32 126), !dbg !115
  br label %lor.lhs.false3.split.split.split.split, !dbg !115

lor.lhs.false3.split.split.split.split:           ; preds = %lor.lhs.false3.split.split.split, %lor.lhs.false3.split.split
  br i1 %cmp4, label %if.then, label %lor.lhs.false5, !dbg !115

lor.lhs.false5:                                   ; preds = %lor.lhs.false3.split.split.split.split
  call void @_sym_notify_basic_block(i64 114775344), !dbg !116
  %35 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !116
  call void @__schedule__(i32 44, i32 126, i32 0, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !116
  %36 = load i32, i32* @cmd, align 4, !dbg !116
  %37 = icmp eq i8* null, %35, !dbg !117
  br i1 %37, label %lor.lhs.false5.split.split, label %lor.lhs.false5.split, !dbg !117

lor.lhs.false5.split:                             ; preds = %lor.lhs.false5
  %38 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !117
  %39 = call i8* @_sym_build_equal(i8* %35, i8* %38), !dbg !117
  br label %lor.lhs.false5.split.split, !dbg !117

lor.lhs.false5.split.split:                       ; preds = %lor.lhs.false5.split, %lor.lhs.false5
  %40 = phi i8* [ null, %lor.lhs.false5 ], [ %39, %lor.lhs.false5.split ], !dbg !117
  %cmp6 = icmp eq i32 %36, 1, !dbg !117
  %41 = icmp eq i8* null, %40, !dbg !118
  br i1 %41, label %lor.lhs.false5.split.split.split.split, label %lor.lhs.false5.split.split.split, !dbg !118

lor.lhs.false5.split.split.split:                 ; preds = %lor.lhs.false5.split.split
  call void @_sym_push_path_constraint_schedule(i8* %40, i1 %cmp6, i64 114784576, i32 4, i32 0, i32 125), !dbg !118
  br label %lor.lhs.false5.split.split.split.split, !dbg !118

lor.lhs.false5.split.split.split.split:           ; preds = %lor.lhs.false5.split.split.split, %lor.lhs.false5.split.split
  br i1 %cmp6, label %if.then, label %if.end, !dbg !118

if.then:                                          ; preds = %lor.lhs.false5.split.split.split.split, %lor.lhs.false3.split.split.split.split, %lor.lhs.false.split.split.split.split, %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114775424), !dbg !119
  call void @_sym_write_memory(i64 ptrtoint (i32* @decodingStatus to i64), i64 4, i8* null, i1 true), !dbg !119
  call void @__schedule__(i32 45, i32 127, i32 0, i32 1, i8* bitcast (i32* @decodingStatus to i8*), i32 4), !dbg !119
  store i32 1, i32* @decodingStatus, align 4, !dbg !119
  br label %if.end, !dbg !121

if.end:                                           ; preds = %if.then, %lor.lhs.false5.split.split.split.split
  call void @_sym_notify_basic_block(i64 114775504), !dbg !122
  %42 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i1 true), !dbg !122
  call void @__schedule__(i32 46, i32 130, i32 0, i32 0, i8* bitcast (i32* @rspStatus to i8*), i32 4), !dbg !122
  %43 = load i32, i32* @rspStatus, align 4, !dbg !122
  %44 = icmp eq i8* null, %42, !dbg !124
  br i1 %44, label %if.end.split.split, label %if.end.split, !dbg !124

if.end.split:                                     ; preds = %if.end
  %45 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !124
  %46 = call i8* @_sym_build_equal(i8* %42, i8* %45), !dbg !124
  br label %if.end.split.split, !dbg !124

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %47 = phi i8* [ null, %if.end ], [ %46, %if.end.split ], !dbg !124
  %cmp7 = icmp eq i32 %43, 1, !dbg !124
  %48 = icmp eq i8* null, %47, !dbg !125
  br i1 %48, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !125

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %47, i1 %cmp7, i64 114785504, i32 5, i32 0, i32 130), !dbg !125
  br label %if.end.split.split.split.split, !dbg !125

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp7, label %if.then8, label %if.end31, !dbg !125

if.then8:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 114775584), !dbg !126
  %49 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !126
  call void @__schedule__(i32 47, i32 131, i32 0, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !126
  %50 = load i32, i32* @cmd, align 4, !dbg !126
  %51 = icmp eq i8* null, %49, !dbg !129
  br i1 %51, label %if.then8.split.split, label %if.then8.split, !dbg !129

if.then8.split:                                   ; preds = %if.then8
  %52 = call i8* @_sym_build_integer(i64 2, i8 32), !dbg !129
  %53 = call i8* @_sym_build_equal(i8* %49, i8* %52), !dbg !129
  br label %if.then8.split.split, !dbg !129

if.then8.split.split:                             ; preds = %if.then8.split, %if.then8
  %54 = phi i8* [ null, %if.then8 ], [ %53, %if.then8.split ], !dbg !129
  %cmp9 = icmp eq i32 %50, 2, !dbg !129
  %55 = icmp eq i8* null, %54, !dbg !130
  br i1 %55, label %if.then8.split.split.split.split, label %if.then8.split.split.split, !dbg !130

if.then8.split.split.split:                       ; preds = %if.then8.split.split
  call void @_sym_push_path_constraint_schedule(i8* %54, i1 %cmp9, i64 114786080, i32 6, i32 0, i32 131), !dbg !130
  br label %if.then8.split.split.split.split, !dbg !130

if.then8.split.split.split.split:                 ; preds = %if.then8.split.split.split, %if.then8.split.split
  br i1 %cmp9, label %if.then10, label %if.end14, !dbg !130

if.then10:                                        ; preds = %if.then8.split.split.split.split
  call void @_sym_notify_basic_block(i64 114775664), !dbg !131
  %56 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i1 true), !dbg !131
  call void @__schedule__(i32 48, i32 132, i32 0, i32 0, i8* bitcast (i32* @systemState to i8*), i32 4), !dbg !131
  %57 = load i32, i32* @systemState, align 4, !dbg !131
  %58 = icmp eq i8* null, %56, !dbg !134
  br i1 %58, label %if.then10.split.split, label %if.then10.split, !dbg !134

if.then10.split:                                  ; preds = %if.then10
  %59 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !134
  %60 = call i8* @_sym_build_not_equal(i8* %56, i8* %59), !dbg !134
  br label %if.then10.split.split, !dbg !134

if.then10.split.split:                            ; preds = %if.then10.split, %if.then10
  %61 = phi i8* [ null, %if.then10 ], [ %60, %if.then10.split ], !dbg !134
  %cmp11 = icmp ne i32 %57, 1, !dbg !134
  %62 = icmp eq i8* null, %61, !dbg !135
  br i1 %62, label %if.then10.split.split.split.split, label %if.then10.split.split.split, !dbg !135

if.then10.split.split.split:                      ; preds = %if.then10.split.split
  call void @_sym_push_path_constraint_schedule(i8* %61, i1 %cmp11, i64 114786656, i32 7, i32 0, i32 132), !dbg !135
  br label %if.then10.split.split.split.split, !dbg !135

if.then10.split.split.split.split:                ; preds = %if.then10.split.split.split, %if.then10.split.split
  br i1 %cmp11, label %if.then12, label %if.else, !dbg !135

if.then12:                                        ; preds = %if.then10.split.split.split.split
  call void @_sym_notify_basic_block(i64 114775744), !dbg !136
  call void @_sym_write_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i8* null, i1 true), !dbg !136
  call void @__schedule__(i32 49, i32 133, i32 0, i32 1, i8* bitcast (i32* @rspStatus to i8*), i32 4), !dbg !136
  store i32 0, i32* @rspStatus, align 4, !dbg !136
  br label %if.end13, !dbg !138

if.else:                                          ; preds = %if.then10.split.split.split.split
  call void @_sym_notify_basic_block(i64 114775824), !dbg !139
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !139
  call void @__schedule__(i32 50, i32 136, i32 0, i32 1, i8* bitcast (i32* @systemState to i8*), i32 4), !dbg !139
  store i32 0, i32* @systemState, align 4, !dbg !139
  br label %if.end13

if.end13:                                         ; preds = %if.else, %if.then12
  call void @_sym_notify_basic_block(i64 114775904), !dbg !141
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !141
  call void @__schedule__(i32 51, i32 139, i32 0, i32 1, i8* bitcast (i32* @sendit to i8*), i32 4), !dbg !141
  store i32 1, i32* @sendit, align 4, !dbg !141
  br label %if.end14, !dbg !142

if.end14:                                         ; preds = %if.end13, %if.then8.split.split.split.split
  call void @_sym_notify_basic_block(i64 114775984), !dbg !143
  %63 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !143
  call void @__schedule__(i32 52, i32 141, i32 0, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !143
  %64 = load i32, i32* @cmd, align 4, !dbg !143
  %65 = icmp eq i8* null, %63, !dbg !145
  br i1 %65, label %if.end14.split.split, label %if.end14.split, !dbg !145

if.end14.split:                                   ; preds = %if.end14
  %66 = call i8* @_sym_build_integer(i64 3, i8 32), !dbg !145
  %67 = call i8* @_sym_build_equal(i8* %63, i8* %66), !dbg !145
  br label %if.end14.split.split, !dbg !145

if.end14.split.split:                             ; preds = %if.end14.split, %if.end14
  %68 = phi i8* [ null, %if.end14 ], [ %67, %if.end14.split ], !dbg !145
  %cmp15 = icmp eq i32 %64, 3, !dbg !145
  %69 = icmp eq i8* null, %68, !dbg !146
  br i1 %69, label %if.end14.split.split.split.split, label %if.end14.split.split.split, !dbg !146

if.end14.split.split.split:                       ; preds = %if.end14.split.split
  call void @_sym_push_path_constraint_schedule(i8* %68, i1 %cmp15, i64 114788240, i32 8, i32 0, i32 141), !dbg !146
  br label %if.end14.split.split.split.split, !dbg !146

if.end14.split.split.split.split:                 ; preds = %if.end14.split.split.split, %if.end14.split.split
  br i1 %cmp15, label %if.then16, label %if.end17, !dbg !146

if.then16:                                        ; preds = %if.end14.split.split.split.split
  call void @_sym_notify_basic_block(i64 114776064), !dbg !147
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !147
  call void @__schedule__(i32 53, i32 143, i32 0, i32 1, i8* bitcast (i32* @sendit to i8*), i32 4), !dbg !147
  store i32 1, i32* @sendit, align 4, !dbg !147
  br label %if.end17, !dbg !149

if.end17:                                         ; preds = %if.then16, %if.end14.split.split.split.split
  call void @_sym_notify_basic_block(i64 114776144), !dbg !150
  %70 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !150
  call void @__schedule__(i32 54, i32 145, i32 0, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !150
  %71 = load i32, i32* @cmd, align 4, !dbg !150
  %72 = icmp eq i8* null, %70, !dbg !152
  br i1 %72, label %if.end17.split.split, label %if.end17.split, !dbg !152

if.end17.split:                                   ; preds = %if.end17
  %73 = call i8* @_sym_build_integer(i64 4, i8 32), !dbg !152
  %74 = call i8* @_sym_build_equal(i8* %70, i8* %73), !dbg !152
  br label %if.end17.split.split, !dbg !152

if.end17.split.split:                             ; preds = %if.end17.split, %if.end17
  %75 = phi i8* [ null, %if.end17 ], [ %74, %if.end17.split ], !dbg !152
  %cmp18 = icmp eq i32 %71, 4, !dbg !152
  %76 = icmp eq i8* null, %75, !dbg !153
  br i1 %76, label %if.end17.split.split.split.split, label %if.end17.split.split.split, !dbg !153

if.end17.split.split.split:                       ; preds = %if.end17.split.split
  call void @_sym_push_path_constraint_schedule(i8* %75, i1 %cmp18, i64 114789168, i32 9, i32 0, i32 145), !dbg !153
  br label %if.end17.split.split.split.split, !dbg !153

if.end17.split.split.split.split:                 ; preds = %if.end17.split.split.split, %if.end17.split.split
  br i1 %cmp18, label %if.then19, label %if.end20, !dbg !153

if.then19:                                        ; preds = %if.end17.split.split.split.split
  call void @_sym_notify_basic_block(i64 114776224), !dbg !154
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !154
  call void @__schedule__(i32 55, i32 147, i32 0, i32 1, i8* bitcast (i32* @sendit to i8*), i32 4), !dbg !154
  store i32 1, i32* @sendit, align 4, !dbg !154
  br label %if.end20, !dbg !156

if.end20:                                         ; preds = %if.then19, %if.end17.split.split.split.split
  call void @_sym_notify_basic_block(i64 114776304), !dbg !157
  %77 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cmd to i64), i64 4, i1 true), !dbg !157
  call void @__schedule__(i32 56, i32 149, i32 0, i32 0, i8* bitcast (i32* @cmd to i8*), i32 4), !dbg !157
  %78 = load i32, i32* @cmd, align 4, !dbg !157
  %79 = icmp eq i8* null, %77, !dbg !159
  br i1 %79, label %if.end20.split.split, label %if.end20.split, !dbg !159

if.end20.split:                                   ; preds = %if.end20
  %80 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !159
  %81 = call i8* @_sym_build_equal(i8* %77, i8* %80), !dbg !159
  br label %if.end20.split.split, !dbg !159

if.end20.split.split:                             ; preds = %if.end20.split, %if.end20
  %82 = phi i8* [ null, %if.end20 ], [ %81, %if.end20.split ], !dbg !159
  %cmp21 = icmp eq i32 %78, 0, !dbg !159
  %83 = icmp eq i8* null, %82, !dbg !160
  br i1 %83, label %if.end20.split.split.split.split, label %if.end20.split.split.split, !dbg !160

if.end20.split.split.split:                       ; preds = %if.end20.split.split
  call void @_sym_push_path_constraint_schedule(i8* %82, i1 %cmp21, i64 114790096, i32 10, i32 0, i32 149), !dbg !160
  br label %if.end20.split.split.split.split, !dbg !160

if.end20.split.split.split.split:                 ; preds = %if.end20.split.split.split, %if.end20.split.split
  br i1 %cmp21, label %if.then22, label %if.end30, !dbg !160

if.then22:                                        ; preds = %if.end20.split.split.split.split
  call void @_sym_notify_basic_block(i64 114776384), !dbg !161
  %84 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i1 true), !dbg !161
  call void @__schedule__(i32 57, i32 150, i32 0, i32 0, i8* bitcast (i32* @systemState to i8*), i32 4), !dbg !161
  %85 = load i32, i32* @systemState, align 4, !dbg !161
  %86 = icmp eq i8* null, %84, !dbg !164
  br i1 %86, label %if.then22.split.split, label %if.then22.split, !dbg !164

if.then22.split:                                  ; preds = %if.then22
  %87 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !164
  %88 = call i8* @_sym_build_not_equal(i8* %84, i8* %87), !dbg !164
  br label %if.then22.split.split, !dbg !164

if.then22.split.split:                            ; preds = %if.then22.split, %if.then22
  %89 = phi i8* [ null, %if.then22 ], [ %88, %if.then22.split ], !dbg !164
  %cmp23 = icmp ne i32 %85, 0, !dbg !164
  %90 = icmp eq i8* null, %89, !dbg !165
  br i1 %90, label %if.then22.split.split.split.split, label %if.then22.split.split.split, !dbg !165

if.then22.split.split.split:                      ; preds = %if.then22.split.split
  call void @_sym_push_path_constraint_schedule(i8* %89, i1 %cmp23, i64 114790672, i32 11, i32 0, i32 150), !dbg !165
  br label %if.then22.split.split.split.split, !dbg !165

if.then22.split.split.split.split:                ; preds = %if.then22.split.split.split, %if.then22.split.split
  br i1 %cmp23, label %if.then24, label %if.else25, !dbg !165

if.then24:                                        ; preds = %if.then22.split.split.split.split
  call void @_sym_notify_basic_block(i64 114776464), !dbg !166
  call void @_sym_write_memory(i64 ptrtoint (i32* @rspStatus to i64), i64 4, i8* null, i1 true), !dbg !166
  call void @__schedule__(i32 58, i32 151, i32 0, i32 1, i8* bitcast (i32* @rspStatus to i8*), i32 4), !dbg !166
  store i32 0, i32* @rspStatus, align 4, !dbg !166
  br label %if.end29, !dbg !168

if.else25:                                        ; preds = %if.then22.split.split.split.split
  call void @_sym_notify_basic_block(i64 114776544), !dbg !169
  %91 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i1 true), !dbg !169
  call void @__schedule__(i32 59, i32 153, i32 0, i32 0, i8* bitcast (i32* @numberOfRecords to i8*), i32 4), !dbg !169
  %92 = load i32, i32* @numberOfRecords, align 4, !dbg !169
  %93 = icmp eq i8* null, %91, !dbg !171
  br i1 %93, label %if.else25.split.split, label %if.else25.split, !dbg !171

if.else25.split:                                  ; preds = %if.else25
  %94 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !171
  %95 = call i8* @_sym_build_add(i8* %91, i8* %94), !dbg !171
  br label %if.else25.split.split, !dbg !171

if.else25.split.split:                            ; preds = %if.else25.split, %if.else25
  %96 = phi i8* [ null, %if.else25 ], [ %95, %if.else25.split ], !dbg !171
  %add = add nsw i32 %92, 1, !dbg !171
  %97 = ptrtoint i32* %tmp_num to i64, !dbg !172
  call void @_sym_write_memory(i64 %97, i64 4, i8* %96, i1 true), !dbg !172
  %98 = bitcast i32* %tmp_num to i8*, !dbg !172
  call void @__schedule__(i32 60, i32 153, i32 0, i32 1, i8* %98, i32 4), !dbg !172
  store i32 %add, i32* %tmp_num, align 4, !dbg !172
  %99 = ptrtoint i32* %tmp_num to i64, !dbg !173
  %100 = call i8* @_sym_read_memory(i64 %99, i64 4, i1 true), !dbg !173
  %101 = bitcast i32* %tmp_num to i8*, !dbg !173
  call void @__schedule__(i32 61, i32 154, i32 0, i32 0, i8* %101, i32 4), !dbg !173
  %102 = load i32, i32* %tmp_num, align 4, !dbg !173
  %103 = icmp eq i8* null, %100, !dbg !175
  br i1 %103, label %if.else25.split.split.split.split, label %if.else25.split.split.split, !dbg !175

if.else25.split.split.split:                      ; preds = %if.else25.split.split
  %104 = call i8* @_sym_build_integer(i64 64, i8 32), !dbg !175
  %105 = call i8* @_sym_build_signed_greater_equal(i8* %100, i8* %104), !dbg !175
  br label %if.else25.split.split.split.split, !dbg !175

if.else25.split.split.split.split:                ; preds = %if.else25.split.split.split, %if.else25.split.split
  %106 = phi i8* [ null, %if.else25.split.split ], [ %105, %if.else25.split.split.split ], !dbg !175
  %cmp26 = icmp sge i32 %102, 64, !dbg !175
  %107 = icmp eq i8* null, %106, !dbg !176
  br i1 %107, label %if.else25.split.split.split.split.split.split, label %if.else25.split.split.split.split.split, !dbg !176

if.else25.split.split.split.split.split:          ; preds = %if.else25.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %106, i1 %cmp26, i64 114755712, i32 12, i32 0, i32 154), !dbg !176
  br label %if.else25.split.split.split.split.split.split, !dbg !176

if.else25.split.split.split.split.split.split:    ; preds = %if.else25.split.split.split.split.split, %if.else25.split.split.split.split
  br i1 %cmp26, label %if.then27, label %if.end28, !dbg !176

if.then27:                                        ; preds = %if.else25.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114776624), !dbg !177
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !177
  call void @__schedule__(i32 62, i32 155, i32 0, i32 1, i8* bitcast (i32* @systemState to i8*), i32 4), !dbg !177
  store i32 0, i32* @systemState, align 4, !dbg !177
  br label %if.end28, !dbg !179

if.end28:                                         ; preds = %if.then27, %if.else25.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114776704), !dbg !180
  call void @_sym_write_memory(i64 ptrtoint (i32* @intervalCounter to i64), i64 4, i8* null, i1 true), !dbg !180
  call void @__schedule__(i32 63, i32 157, i32 0, i32 1, i8* bitcast (i32* @intervalCounter to i8*), i32 4), !dbg !180
  store i32 0, i32* @intervalCounter, align 4, !dbg !180
  call void @_sym_write_memory(i64 ptrtoint (i32* @tickCounter to i64), i64 4, i8* null, i1 true), !dbg !181
  call void @__schedule__(i32 64, i32 158, i32 0, i32 1, i8* bitcast (i32* @tickCounter to i8*), i32 4), !dbg !181
  store i32 0, i32* @tickCounter, align 4, !dbg !181
  call void @_sym_write_memory(i64 ptrtoint (i32* @numberOfRecords to i64), i64 4, i8* null, i1 true), !dbg !182
  call void @__schedule__(i32 65, i32 159, i32 0, i32 1, i8* bitcast (i32* @numberOfRecords to i8*), i32 4), !dbg !182
  store i32 0, i32* @numberOfRecords, align 4, !dbg !182
  %108 = ptrtoint i32* %_startTime to i64, !dbg !183
  %109 = call i8* @_sym_read_memory(i64 %108, i64 4, i1 true), !dbg !183
  %110 = bitcast i32* %_startTime to i8*, !dbg !183
  call void @__schedule__(i32 66, i32 160, i32 0, i32 0, i8* %110, i32 4), !dbg !183
  %111 = load i32, i32* %_startTime, align 4, !dbg !183
  call void @_sym_write_memory(i64 ptrtoint (i32* @startTime to i64), i64 4, i8* %109, i1 true), !dbg !184
  call void @__schedule__(i32 67, i32 160, i32 0, i32 1, i8* bitcast (i32* @startTime to i8*), i32 4), !dbg !184
  store i32 %111, i32* @startTime, align 4, !dbg !184
  %112 = ptrtoint i32* %_interval to i64, !dbg !185
  %113 = call i8* @_sym_read_memory(i64 %112, i64 4, i1 true), !dbg !185
  %114 = bitcast i32* %_interval to i8*, !dbg !185
  call void @__schedule__(i32 68, i32 161, i32 0, i32 0, i8* %114, i32 4), !dbg !185
  %115 = load i32, i32* %_interval, align 4, !dbg !185
  call void @_sym_write_memory(i64 ptrtoint (i32* @interval to i64), i64 4, i8* %113, i1 true), !dbg !186
  call void @__schedule__(i32 69, i32 161, i32 0, i32 1, i8* bitcast (i32* @interval to i8*), i32 4), !dbg !186
  store i32 %115, i32* @interval, align 4, !dbg !186
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !187
  call void @__schedule__(i32 70, i32 162, i32 0, i32 1, i8* bitcast (i32* @systemState to i8*), i32 4), !dbg !187
  store i32 1, i32* @systemState, align 4, !dbg !187
  call void @_sym_write_memory(i64 ptrtoint (i32* @sendit to i64), i64 4, i8* null, i1 true), !dbg !188
  call void @__schedule__(i32 71, i32 169, i32 0, i32 1, i8* bitcast (i32* @sendit to i8*), i32 4), !dbg !188
  store i32 1, i32* @sendit, align 4, !dbg !188
  br label %if.end29

if.end29:                                         ; preds = %if.end28, %if.then24
  call void @_sym_notify_basic_block(i64 114776784), !dbg !189
  br label %if.end30, !dbg !189

if.end30:                                         ; preds = %if.end29, %if.end20.split.split.split.split
  call void @_sym_notify_basic_block(i64 114776864), !dbg !190
  br label %if.end31, !dbg !190

if.end31:                                         ; preds = %if.end30, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 114776944), !dbg !191
  call void @__schedule__(i32 -1, i32 175, i32 0, i32 3, i8* null, i32 -1), !dbg !191
  ret void, !dbg !191
}

declare dso_local i32 @getchar_symbolized(...) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !192 {
entry:
  call void @_sym_notify_basic_block(i64 114798688), !dbg !193
  call void @_sym_write_memory(i64 ptrtoint (i32* @systemState to i64), i64 4, i8* null, i1 true), !dbg !193
  store i32 0, i32* @systemState, align 4, !dbg !193
  ret void, !dbg !194
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !195 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 0, i32* @systemState, align 4, !dbg !198
  ret i32 0, !dbg !199
}

declare void @_sym_initialize()

define internal void @__sym_ctor() {
  call void @_sym_initialize()
  ret void
}

declare i32 @getchar_symbolized_fixed(i32)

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
  store [64 x i32] zeroinitializer, [64 x i32]* @records, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @cmd, align 4
  store i32 0, i32* @rspStatus, align 4
  store i32 0, i32* @decodingStatus, align 4
  store i32 0, i32* @sendit, align 4
  store [64 x i32] zeroinitializer, [64 x i32]* @msgBuffer, align 4
  ret void
}

declare void @__dd4av_assert_fail__(i32, i32)

declare void @__schedule__(i32, i32, i32, i32, i8*, i32)

attributes #0 = { noinline nounwind optnone uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!38, !39, !40}
!llvm.ident = !{!41}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "systemState", scope: !2, file: !3, line: 28, type: !8, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "logger2.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AV_NI/logger2")
!4 = !{}
!5 = !{!6, !9, !14, !16, !18, !20, !22, !24, !26, !28, !0, !30, !32, !34, !36}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression())
!7 = distinct !DIGlobalVariable(name: "numberOfRecords", scope: !2, file: !3, line: 10, type: !8, isLocal: false, isDefinition: true)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "records", scope: !2, file: !3, line: 11, type: !11, isLocal: false, isDefinition: true)
!11 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 2048, elements: !12)
!12 = !{!13}
!13 = !DISubrange(count: 64)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(name: "msgBuffer", scope: !2, file: !3, line: 15, type: !11, isLocal: false, isDefinition: true)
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
!33 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 52, type: !8, isLocal: false, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 52, type: !8, isLocal: false, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 52, type: !8, isLocal: false, isDefinition: true)
!38 = !{i32 7, !"Dwarf Version", i32 4}
!39 = !{i32 2, !"Debug Info Version", i32 3}
!40 = !{i32 1, !"wchar_size", i32 4}
!41 = !{!"clang version 12.0.1"}
!42 = distinct !DISubprogram(name: "stop", scope: !3, file: !3, line: 55, type: !43, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!43 = !DISubroutineType(types: !44)
!44 = !{null}
!45 = !DILocation(line: 58, column: 17, scope: !42)
!46 = !DILocation(line: 59, column: 1, scope: !42)
!47 = distinct !DISubprogram(name: "start", scope: !3, file: !3, line: 61, type: !48, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!48 = !DISubroutineType(types: !49)
!49 = !{null, !8, !8}
!50 = !DILocalVariable(name: "_startTime", arg: 1, scope: !47, file: !3, line: 61, type: !8)
!51 = !DILocation(line: 61, column: 16, scope: !47)
!52 = !DILocalVariable(name: "_interval", arg: 2, scope: !47, file: !3, line: 61, type: !8)
!53 = !DILocation(line: 61, column: 32, scope: !47)
!54 = !DILocation(line: 63, column: 9, scope: !55)
!55 = distinct !DILexicalBlock(scope: !47, file: !3, line: 63, column: 9)
!56 = !DILocation(line: 63, column: 24, scope: !55)
!57 = !DILocation(line: 63, column: 27, scope: !55)
!58 = !DILocation(line: 63, column: 9, scope: !47)
!59 = !DILocation(line: 65, column: 21, scope: !60)
!60 = distinct !DILexicalBlock(scope: !55, file: !3, line: 63, column: 34)
!61 = !DILocation(line: 66, column: 5, scope: !60)
!62 = !DILocation(line: 67, column: 21, scope: !47)
!63 = !DILocation(line: 68, column: 17, scope: !47)
!64 = !DILocation(line: 69, column: 21, scope: !47)
!65 = !DILocation(line: 70, column: 17, scope: !47)
!66 = !DILocation(line: 70, column: 15, scope: !47)
!67 = !DILocation(line: 71, column: 16, scope: !47)
!68 = !DILocation(line: 71, column: 14, scope: !47)
!69 = !DILocation(line: 72, column: 17, scope: !47)
!70 = !DILocation(line: 75, column: 1, scope: !47)
!71 = distinct !DISubprogram(name: "task_measure1", scope: !3, file: !3, line: 78, type: !43, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!72 = !DILocation(line: 80, column: 13, scope: !71)
!73 = !DILocation(line: 81, column: 20, scope: !71)
!74 = !DILocation(line: 82, column: 31, scope: !71)
!75 = !DILocation(line: 82, column: 13, scope: !71)
!76 = !DILocation(line: 83, column: 28, scope: !71)
!77 = !DILocation(line: 83, column: 13, scope: !71)
!78 = !DILocation(line: 85, column: 13, scope: !71)
!79 = !DILocation(line: 86, column: 21, scope: !71)
!80 = !DILocation(line: 89, column: 24, scope: !71)
!81 = !DILocation(line: 90, column: 37, scope: !71)
!82 = !DILocation(line: 90, column: 17, scope: !71)
!83 = !DILocation(line: 90, column: 9, scope: !71)
!84 = !DILocation(line: 90, column: 34, scope: !71)
!85 = !DILocation(line: 92, column: 24, scope: !71)
!86 = !DILocation(line: 94, column: 1, scope: !71)
!87 = distinct !DISubprogram(name: "task_measure2", scope: !3, file: !3, line: 97, type: !43, scopeLine: 97, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!88 = !DILocation(line: 99, column: 13, scope: !87)
!89 = !DILocation(line: 100, column: 21, scope: !87)
!90 = !DILocation(line: 101, column: 12, scope: !91)
!91 = distinct !DILexicalBlock(scope: !87, file: !3, line: 101, column: 12)
!92 = !DILocation(line: 101, column: 24, scope: !91)
!93 = !DILocation(line: 101, column: 12, scope: !87)
!94 = !DILocation(line: 103, column: 9, scope: !95)
!95 = distinct !DILexicalBlock(scope: !91, file: !3, line: 101, column: 29)
!96 = !DILocation(line: 108, column: 1, scope: !87)
!97 = distinct !DISubprogram(name: "task_communicate", scope: !3, file: !3, line: 111, type: !43, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!98 = !DILocation(line: 113, column: 13, scope: !97)
!99 = !DILocation(line: 116, column: 13, scope: !97)
!100 = !DILocation(line: 117, column: 13, scope: !97)
!101 = !DILocation(line: 120, column: 15, scope: !97)
!102 = !DILocation(line: 120, column: 13, scope: !97)
!103 = !DILocation(line: 122, column: 21, scope: !97)
!104 = !DILocation(line: 122, column: 19, scope: !97)
!105 = !DILocation(line: 123, column: 24, scope: !97)
!106 = !DILocation(line: 125, column: 12, scope: !107)
!107 = distinct !DILexicalBlock(scope: !97, file: !3, line: 125, column: 12)
!108 = !DILocation(line: 125, column: 15, scope: !107)
!109 = !DILocation(line: 125, column: 19, scope: !107)
!110 = !DILocation(line: 125, column: 22, scope: !107)
!111 = !DILocation(line: 125, column: 25, scope: !107)
!112 = !DILocation(line: 125, column: 29, scope: !107)
!113 = !DILocation(line: 126, column: 17, scope: !107)
!114 = !DILocation(line: 126, column: 20, scope: !107)
!115 = !DILocation(line: 126, column: 24, scope: !107)
!116 = !DILocation(line: 126, column: 27, scope: !107)
!117 = !DILocation(line: 126, column: 30, scope: !107)
!118 = !DILocation(line: 125, column: 12, scope: !97)
!119 = !DILocation(line: 127, column: 28, scope: !120)
!120 = distinct !DILexicalBlock(scope: !107, file: !3, line: 126, column: 35)
!121 = !DILocation(line: 128, column: 9, scope: !120)
!122 = !DILocation(line: 130, column: 13, scope: !123)
!123 = distinct !DILexicalBlock(scope: !97, file: !3, line: 130, column: 13)
!124 = !DILocation(line: 130, column: 23, scope: !123)
!125 = !DILocation(line: 130, column: 13, scope: !97)
!126 = !DILocation(line: 131, column: 17, scope: !127)
!127 = distinct !DILexicalBlock(scope: !128, file: !3, line: 131, column: 17)
!128 = distinct !DILexicalBlock(scope: !123, file: !3, line: 130, column: 29)
!129 = !DILocation(line: 131, column: 21, scope: !127)
!130 = !DILocation(line: 131, column: 17, scope: !128)
!131 = !DILocation(line: 132, column: 21, scope: !132)
!132 = distinct !DILexicalBlock(scope: !133, file: !3, line: 132, column: 21)
!133 = distinct !DILexicalBlock(scope: !127, file: !3, line: 131, column: 27)
!134 = !DILocation(line: 132, column: 33, scope: !132)
!135 = !DILocation(line: 132, column: 21, scope: !133)
!136 = !DILocation(line: 133, column: 31, scope: !137)
!137 = distinct !DILexicalBlock(scope: !132, file: !3, line: 132, column: 39)
!138 = !DILocation(line: 134, column: 17, scope: !137)
!139 = !DILocation(line: 136, column: 33, scope: !140)
!140 = distinct !DILexicalBlock(scope: !132, file: !3, line: 134, column: 24)
!141 = !DILocation(line: 139, column: 24, scope: !133)
!142 = !DILocation(line: 140, column: 13, scope: !133)
!143 = !DILocation(line: 141, column: 17, scope: !144)
!144 = distinct !DILexicalBlock(scope: !128, file: !3, line: 141, column: 17)
!145 = !DILocation(line: 141, column: 21, scope: !144)
!146 = !DILocation(line: 141, column: 17, scope: !128)
!147 = !DILocation(line: 143, column: 23, scope: !148)
!148 = distinct !DILexicalBlock(scope: !144, file: !3, line: 141, column: 27)
!149 = !DILocation(line: 144, column: 13, scope: !148)
!150 = !DILocation(line: 145, column: 17, scope: !151)
!151 = distinct !DILexicalBlock(scope: !128, file: !3, line: 145, column: 17)
!152 = !DILocation(line: 145, column: 21, scope: !151)
!153 = !DILocation(line: 145, column: 17, scope: !128)
!154 = !DILocation(line: 147, column: 23, scope: !155)
!155 = distinct !DILexicalBlock(scope: !151, file: !3, line: 145, column: 27)
!156 = !DILocation(line: 148, column: 13, scope: !155)
!157 = !DILocation(line: 149, column: 17, scope: !158)
!158 = distinct !DILexicalBlock(scope: !128, file: !3, line: 149, column: 17)
!159 = !DILocation(line: 149, column: 21, scope: !158)
!160 = !DILocation(line: 149, column: 17, scope: !128)
!161 = !DILocation(line: 150, column: 21, scope: !162)
!162 = distinct !DILexicalBlock(scope: !163, file: !3, line: 150, column: 21)
!163 = distinct !DILexicalBlock(scope: !158, file: !3, line: 149, column: 27)
!164 = !DILocation(line: 150, column: 33, scope: !162)
!165 = !DILocation(line: 150, column: 21, scope: !163)
!166 = !DILocation(line: 151, column: 31, scope: !167)
!167 = distinct !DILexicalBlock(scope: !162, file: !3, line: 150, column: 39)
!168 = !DILocation(line: 152, column: 17, scope: !167)
!169 = !DILocation(line: 153, column: 35, scope: !170)
!170 = distinct !DILexicalBlock(scope: !162, file: !3, line: 152, column: 24)
!171 = !DILocation(line: 153, column: 51, scope: !170)
!172 = !DILocation(line: 153, column: 25, scope: !170)
!173 = !DILocation(line: 154, column: 25, scope: !174)
!174 = distinct !DILexicalBlock(scope: !170, file: !3, line: 154, column: 25)
!175 = !DILocation(line: 154, column: 33, scope: !174)
!176 = !DILocation(line: 154, column: 25, scope: !170)
!177 = !DILocation(line: 155, column: 37, scope: !178)
!178 = distinct !DILexicalBlock(scope: !174, file: !3, line: 154, column: 40)
!179 = !DILocation(line: 156, column: 21, scope: !178)
!180 = !DILocation(line: 157, column: 37, scope: !170)
!181 = !DILocation(line: 158, column: 33, scope: !170)
!182 = !DILocation(line: 159, column: 37, scope: !170)
!183 = !DILocation(line: 160, column: 33, scope: !170)
!184 = !DILocation(line: 160, column: 31, scope: !170)
!185 = !DILocation(line: 161, column: 32, scope: !170)
!186 = !DILocation(line: 161, column: 30, scope: !170)
!187 = !DILocation(line: 162, column: 33, scope: !170)
!188 = !DILocation(line: 169, column: 28, scope: !170)
!189 = !DILocation(line: 172, column: 13, scope: !163)
!190 = !DILocation(line: 173, column: 9, scope: !128)
!191 = !DILocation(line: 175, column: 1, scope: !97)
!192 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 178, type: !43, scopeLine: 178, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!193 = !DILocation(line: 179, column: 15, scope: !192)
!194 = !DILocation(line: 180, column: 1, scope: !192)
!195 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 181, type: !196, scopeLine: 181, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!196 = !DISubroutineType(types: !197)
!197 = !{!8}
!198 = !DILocation(line: 182, column: 17, scope: !195)
!199 = !DILocation(line: 184, column: 5, scope: !195)
