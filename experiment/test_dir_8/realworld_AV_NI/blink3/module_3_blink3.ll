; ModuleID = 'module_2_blink3.ll'
source_filename = "blink3.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@timerCount = dso_local global i32 0, align 4, !dbg !0
@LED_0 = dso_local global i32 0, align 4, !dbg !9
@LED_1 = dso_local global i32 0, align 4, !dbg !11
@P1OUT = dso_local global i32 0, align 4, !dbg !6
@cnt1 = dso_local global i32 0, align 4, !dbg !35
@cnt2 = dso_local global i32 0, align 4, !dbg !37
@cnt3 = dso_local global i32 0, align 4, !dbg !39
@cnt4 = dso_local global i32 0, align 4, !dbg !41
@cnt5 = dso_local global i32 0, align 4, !dbg !43
@WDTPW = dso_local global i32 0, align 4, !dbg !15
@WDTHOLD = dso_local global i32 0, align 4, !dbg !19
@WDTCTL = dso_local global i32 0, align 4, !dbg !17
@LED_DIR = dso_local global i32 0, align 4, !dbg !21
@LED_OUT = dso_local global i32 0, align 4, !dbg !23
@CCIE = dso_local global i32 0, align 4, !dbg !27
@CCTL0 = dso_local global i32 0, align 4, !dbg !25
@TASSEL_2 = dso_local global i32 0, align 4, !dbg !31
@MC_2 = dso_local global i32 0, align 4, !dbg !33
@TACTL = dso_local global i32 0, align 4, !dbg !29
@WDTCLT = dso_local global i32 0, align 4, !dbg !13
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [5 x void ()*] [void ()* @Timer_A, void ()* @Timer_B, void ()* @Timer_C, void ()* @Timer_Force, void ()* @Timer_Reset]
@__thread_functions__ = constant void ()** getelementptr inbounds ([5 x void ()*], [5 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 5
@__thread_priorities_internal_array = private constant [5 x i32] [i32 2, i32 2, i32 4, i32 3, i32 5]
@__thread_priorities__ = constant i32* getelementptr inbounds ([5 x i32], [5 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @Timer_A() #0 !dbg !50 {
entry:
  call void @_sym_notify_basic_block(i64 112796896), !dbg !53
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !53
  call void @__schedule__(i32 3, i32 95, i32 0, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !53
  %1 = load i32, i32* @timerCount, align 4, !dbg !53
  %2 = icmp eq i8* null, %0, !dbg !53
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !53

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !53
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !53
  br label %entry.split.split, !dbg !53

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !53
  %inc = add i32 %1, 1, !dbg !53
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* %5, i1 true), !dbg !53
  call void @__schedule__(i32 4, i32 95, i32 0, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !53
  store i32 %inc, i32* @timerCount, align 4, !dbg !53
  %6 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !54
  call void @__schedule__(i32 5, i32 97, i32 0, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !54
  %7 = load i32, i32* @timerCount, align 4, !dbg !54
  %8 = icmp eq i8* null, %6, !dbg !56
  br i1 %8, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !56

entry.split.split.split:                          ; preds = %entry.split.split
  %9 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !56
  %10 = call i8* @_sym_build_equal(i8* %6, i8* %9), !dbg !56
  br label %entry.split.split.split.split, !dbg !56

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %11 = phi i8* [ null, %entry.split.split ], [ %10, %entry.split.split.split ], !dbg !56
  %cmp = icmp eq i32 %7, 1, !dbg !56
  %12 = icmp eq i8* null, %11, !dbg !57
  br i1 %12, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !57

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %11, i1 %cmp, i64 112825840, i32 0, i32 0, i32 97), !dbg !57
  br label %entry.split.split.split.split.split.split, !dbg !57

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !57

if.then:                                          ; preds = %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 112824976), !dbg !58
  %13 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !58
  call void @__schedule__(i32 6, i32 98, i32 0, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !58
  %14 = load i32, i32* @LED_0, align 4, !dbg !58
  %15 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !60
  call void @__schedule__(i32 7, i32 98, i32 0, i32 0, i8* bitcast (i32* @LED_1 to i8*), i32 4), !dbg !60
  %16 = load i32, i32* @LED_1, align 4, !dbg !60
  %17 = icmp eq i8* null, %13, !dbg !61
  %18 = icmp eq i8* null, %15, !dbg !61
  %19 = and i1 %17, %18, !dbg !61
  br i1 %19, label %if.then.split.split, label %if.then.split, !dbg !61

if.then.split:                                    ; preds = %if.then
  br i1 %17, label %20, label %23, !dbg !61

20:                                               ; preds = %if.then.split
  %21 = zext i32 %14 to i64, !dbg !61
  %22 = call i8* @_sym_build_integer(i64 %21, i8 32), !dbg !61
  br label %23, !dbg !61

23:                                               ; preds = %20, %if.then.split
  %24 = phi i8* [ %13, %if.then.split ], [ %22, %20 ], !dbg !61
  br i1 %18, label %25, label %28, !dbg !61

25:                                               ; preds = %23
  %26 = zext i32 %16 to i64, !dbg !61
  %27 = call i8* @_sym_build_integer(i64 %26, i8 32), !dbg !61
  br label %28, !dbg !61

28:                                               ; preds = %25, %23
  %29 = phi i8* [ %15, %23 ], [ %27, %25 ], !dbg !61
  %30 = call i8* @_sym_build_add(i8* %24, i8* %29), !dbg !61
  br label %if.then.split.split, !dbg !61

if.then.split.split:                              ; preds = %28, %if.then
  %31 = phi i8* [ null, %if.then ], [ %30, %28 ], !dbg !61
  %add = add nsw i32 %14, %16, !dbg !61
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %31, i1 true), !dbg !62
  call void @__schedule__(i32 8, i32 98, i32 0, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !62
  store i32 %add, i32* @P1OUT, align 4, !dbg !62
  br label %if.end, !dbg !63

if.end:                                           ; preds = %if.then.split.split, %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 112825056), !dbg !64
  %32 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !64
  call void @__schedule__(i32 9, i32 100, i32 0, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !64
  %33 = load i32, i32* @cnt1, align 4, !dbg !64
  %34 = icmp eq i8* null, %32, !dbg !64
  br i1 %34, label %if.end.split.split, label %if.end.split, !dbg !64

if.end.split:                                     ; preds = %if.end
  %35 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !64
  %36 = call i8* @_sym_build_add(i8* %32, i8* %35), !dbg !64
  br label %if.end.split.split, !dbg !64

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %37 = phi i8* [ null, %if.end ], [ %36, %if.end.split ], !dbg !64
  %inc1 = add nsw i32 %33, 1, !dbg !64
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %37, i1 true), !dbg !64
  call void @__schedule__(i32 10, i32 100, i32 0, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !64
  store i32 %inc1, i32* @cnt1, align 4, !dbg !64
  call void @__schedule__(i32 -1, i32 102, i32 0, i32 3, i8* null, i32 -1), !dbg !65
  ret void, !dbg !65
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @Timer_B() #0 !dbg !66 {
entry:
  call void @_sym_notify_basic_block(i64 112827184), !dbg !67
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !67
  call void @__schedule__(i32 11, i32 109, i32 1, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !67
  store i32 1, i32* @timerCount, align 4, !dbg !67
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !68
  call void @__schedule__(i32 12, i32 111, i32 1, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !68
  %1 = load i32, i32* @timerCount, align 4, !dbg !68
  %2 = icmp eq i8* null, %0, !dbg !70
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !70

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !70
  %4 = call i8* @_sym_build_equal(i8* %0, i8* %3), !dbg !70
  br label %entry.split.split, !dbg !70

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !70
  %cmp = icmp eq i32 %1, 1, !dbg !70
  %6 = icmp eq i8* null, %5, !dbg !71
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !71

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 112828848, i32 1, i32 1, i32 111), !dbg !71
  br label %entry.split.split.split.split, !dbg !71

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !71

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 112827728), !dbg !72
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !72
  call void @__schedule__(i32 13, i32 112, i32 1, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !72
  %8 = load i32, i32* @LED_0, align 4, !dbg !72
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %7, i1 true), !dbg !74
  call void @__schedule__(i32 14, i32 112, i32 1, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !74
  store i32 %8, i32* @P1OUT, align 4, !dbg !74
  br label %if.end, !dbg !75

if.end:                                           ; preds = %if.then, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 112827808), !dbg !76
  %9 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !76
  call void @__schedule__(i32 15, i32 114, i32 1, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !76
  %10 = load i32, i32* @cnt2, align 4, !dbg !76
  %11 = icmp eq i8* null, %9, !dbg !76
  br i1 %11, label %if.end.split.split, label %if.end.split, !dbg !76

if.end.split:                                     ; preds = %if.end
  %12 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !76
  %13 = call i8* @_sym_build_add(i8* %9, i8* %12), !dbg !76
  br label %if.end.split.split, !dbg !76

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %14 = phi i8* [ null, %if.end ], [ %13, %if.end.split ], !dbg !76
  %inc = add nsw i32 %10, 1, !dbg !76
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %14, i1 true), !dbg !76
  call void @__schedule__(i32 16, i32 114, i32 1, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !76
  store i32 %inc, i32* @cnt2, align 4, !dbg !76
  call void @__schedule__(i32 -1, i32 116, i32 1, i32 3, i8* null, i32 -1), !dbg !77
  ret void, !dbg !77
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @Timer_C() #0 !dbg !78 {
entry:
  call void @_sym_notify_basic_block(i64 112829984), !dbg !79
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !79
  call void @__schedule__(i32 17, i32 123, i32 2, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !79
  store i32 1, i32* @timerCount, align 4, !dbg !79
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !80
  call void @__schedule__(i32 18, i32 125, i32 2, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !80
  %1 = load i32, i32* @timerCount, align 4, !dbg !80
  %2 = icmp eq i8* null, %0, !dbg !82
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !82

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !82
  %4 = call i8* @_sym_build_equal(i8* %0, i8* %3), !dbg !82
  br label %entry.split.split, !dbg !82

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !82
  %cmp = icmp eq i32 %1, 1, !dbg !82
  %6 = icmp eq i8* null, %5, !dbg !83
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !83

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 112831584, i32 2, i32 2, i32 125), !dbg !83
  br label %entry.split.split.split.split, !dbg !83

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !83

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 112830464), !dbg !84
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !84
  call void @__schedule__(i32 19, i32 126, i32 2, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !84
  %8 = load i32, i32* @LED_0, align 4, !dbg !84
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %7, i1 true), !dbg !86
  call void @__schedule__(i32 20, i32 126, i32 2, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !86
  store i32 %8, i32* @P1OUT, align 4, !dbg !86
  br label %if.end, !dbg !87

if.end:                                           ; preds = %if.then, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 112830544), !dbg !88
  %9 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !88
  call void @__schedule__(i32 21, i32 128, i32 2, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !88
  %10 = load i32, i32* @cnt3, align 4, !dbg !88
  %11 = icmp eq i8* null, %9, !dbg !88
  br i1 %11, label %if.end.split.split, label %if.end.split, !dbg !88

if.end.split:                                     ; preds = %if.end
  %12 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !88
  %13 = call i8* @_sym_build_add(i8* %9, i8* %12), !dbg !88
  br label %if.end.split.split, !dbg !88

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %14 = phi i8* [ null, %if.end ], [ %13, %if.end.split ], !dbg !88
  %inc = add nsw i32 %10, 1, !dbg !88
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %14, i1 true), !dbg !88
  call void @__schedule__(i32 22, i32 128, i32 2, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !88
  store i32 %inc, i32* @cnt3, align 4, !dbg !88
  call void @__schedule__(i32 -1, i32 130, i32 2, i32 3, i8* null, i32 -1), !dbg !89
  ret void, !dbg !89
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @Timer_Force() #0 !dbg !90 {
entry:
  call void @_sym_notify_basic_block(i64 112832720), !dbg !91
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !91
  call void @__schedule__(i32 23, i32 136, i32 3, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !91
  %1 = load i32, i32* @timerCount, align 4, !dbg !91
  %2 = icmp eq i8* null, %0, !dbg !91
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !91

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !91
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !91
  br label %entry.split.split, !dbg !91

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !91
  %inc = add i32 %1, 1, !dbg !91
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* %5, i1 true), !dbg !91
  call void @__schedule__(i32 24, i32 136, i32 3, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !91
  store i32 %inc, i32* @timerCount, align 4, !dbg !91
  %6 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !92
  call void @__schedule__(i32 25, i32 137, i32 3, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !92
  %7 = load i32, i32* @cnt4, align 4, !dbg !92
  %8 = icmp eq i8* null, %6, !dbg !92
  br i1 %8, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !92

entry.split.split.split:                          ; preds = %entry.split.split
  %9 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !92
  %10 = call i8* @_sym_build_add(i8* %6, i8* %9), !dbg !92
  br label %entry.split.split.split.split, !dbg !92

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %11 = phi i8* [ null, %entry.split.split ], [ %10, %entry.split.split.split ], !dbg !92
  %inc1 = add nsw i32 %7, 1, !dbg !92
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %11, i1 true), !dbg !92
  call void @__schedule__(i32 26, i32 137, i32 3, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !92
  store i32 %inc1, i32* @cnt4, align 4, !dbg !92
  call void @__schedule__(i32 -1, i32 140, i32 3, i32 3, i8* null, i32 -1), !dbg !93
  ret void, !dbg !93
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @Timer_Reset() #0 !dbg !94 {
entry:
  call void @_sym_notify_basic_block(i64 112834336), !dbg !95
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !95
  call void @__schedule__(i32 27, i32 146, i32 4, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !95
  store i32 0, i32* @timerCount, align 4, !dbg !95
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i1 true), !dbg !96
  call void @__schedule__(i32 28, i32 148, i32 4, i32 0, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !96
  %1 = load i32, i32* @cnt5, align 4, !dbg !96
  %2 = icmp eq i8* null, %0, !dbg !96
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !96

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !96
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !96
  br label %entry.split.split, !dbg !96

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !96
  %inc = add nsw i32 %1, 1, !dbg !96
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i8* %5, i1 true), !dbg !96
  call void @__schedule__(i32 29, i32 148, i32 4, i32 1, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !96
  store i32 %inc, i32* @cnt5, align 4, !dbg !96
  call void @__schedule__(i32 -1, i32 150, i32 4, i32 3, i8* null, i32 -1), !dbg !97
  ret void, !dbg !97
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !98 {
entry:
  call void @_sym_notify_basic_block(i64 112835632), !dbg !99
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @WDTPW to i64), i64 4, i1 true), !dbg !99
  %1 = load i32, i32* @WDTPW, align 4, !dbg !99
  %2 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @WDTHOLD to i64), i64 4, i1 true), !dbg !100
  %3 = load i32, i32* @WDTHOLD, align 4, !dbg !100
  %4 = icmp eq i8* null, %0, !dbg !101
  %5 = icmp eq i8* null, %2, !dbg !101
  %6 = and i1 %4, %5, !dbg !101
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !101

entry.split:                                      ; preds = %entry
  br i1 %4, label %7, label %10, !dbg !101

7:                                                ; preds = %entry.split
  %8 = zext i32 %1 to i64, !dbg !101
  %9 = call i8* @_sym_build_integer(i64 %8, i8 32), !dbg !101
  br label %10, !dbg !101

10:                                               ; preds = %7, %entry.split
  %11 = phi i8* [ %0, %entry.split ], [ %9, %7 ], !dbg !101
  br i1 %5, label %12, label %15, !dbg !101

12:                                               ; preds = %10
  %13 = zext i32 %3 to i64, !dbg !101
  %14 = call i8* @_sym_build_integer(i64 %13, i8 32), !dbg !101
  br label %15, !dbg !101

15:                                               ; preds = %12, %10
  %16 = phi i8* [ %2, %10 ], [ %14, %12 ], !dbg !101
  %17 = call i8* @_sym_build_add(i8* %11, i8* %16), !dbg !101
  br label %entry.split.split, !dbg !101

entry.split.split:                                ; preds = %15, %entry
  %18 = phi i8* [ null, %entry ], [ %17, %15 ], !dbg !101
  %add = add nsw i32 %1, %3, !dbg !101
  call void @_sym_write_memory(i64 ptrtoint (i32* @WDTCTL to i64), i64 4, i8* %18, i1 true), !dbg !102
  store i32 %add, i32* @WDTCTL, align 4, !dbg !102
  %19 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !103
  %20 = load i32, i32* @LED_0, align 4, !dbg !103
  %21 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !104
  %22 = load i32, i32* @LED_1, align 4, !dbg !104
  %23 = icmp eq i8* null, %19, !dbg !105
  %24 = icmp eq i8* null, %21, !dbg !105
  %25 = and i1 %23, %24, !dbg !105
  br i1 %25, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !105

entry.split.split.split:                          ; preds = %entry.split.split
  br i1 %23, label %26, label %29, !dbg !105

26:                                               ; preds = %entry.split.split.split
  %27 = zext i32 %20 to i64, !dbg !105
  %28 = call i8* @_sym_build_integer(i64 %27, i8 32), !dbg !105
  br label %29, !dbg !105

29:                                               ; preds = %26, %entry.split.split.split
  %30 = phi i8* [ %19, %entry.split.split.split ], [ %28, %26 ], !dbg !105
  br i1 %24, label %31, label %34, !dbg !105

31:                                               ; preds = %29
  %32 = zext i32 %22 to i64, !dbg !105
  %33 = call i8* @_sym_build_integer(i64 %32, i8 32), !dbg !105
  br label %34, !dbg !105

34:                                               ; preds = %31, %29
  %35 = phi i8* [ %21, %29 ], [ %33, %31 ], !dbg !105
  %36 = call i8* @_sym_build_add(i8* %30, i8* %35), !dbg !105
  br label %entry.split.split.split.split, !dbg !105

entry.split.split.split.split:                    ; preds = %34, %entry.split.split
  %37 = phi i8* [ null, %entry.split.split ], [ %36, %34 ], !dbg !105
  %add1 = add nsw i32 %20, %22, !dbg !105
  call void @_sym_write_memory(i64 ptrtoint (i32* @LED_DIR to i64), i64 4, i8* %37, i1 true), !dbg !106
  store i32 %add1, i32* @LED_DIR, align 4, !dbg !106
  %38 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !107
  %39 = load i32, i32* @LED_0, align 4, !dbg !107
  %40 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !108
  %41 = load i32, i32* @LED_1, align 4, !dbg !108
  %42 = icmp eq i8* null, %38, !dbg !109
  %43 = icmp eq i8* null, %40, !dbg !109
  %44 = and i1 %42, %43, !dbg !109
  br i1 %44, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !109

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  br i1 %42, label %45, label %48, !dbg !109

45:                                               ; preds = %entry.split.split.split.split.split
  %46 = zext i32 %39 to i64, !dbg !109
  %47 = call i8* @_sym_build_integer(i64 %46, i8 32), !dbg !109
  br label %48, !dbg !109

48:                                               ; preds = %45, %entry.split.split.split.split.split
  %49 = phi i8* [ %38, %entry.split.split.split.split.split ], [ %47, %45 ], !dbg !109
  br i1 %43, label %50, label %53, !dbg !109

50:                                               ; preds = %48
  %51 = zext i32 %41 to i64, !dbg !109
  %52 = call i8* @_sym_build_integer(i64 %51, i8 32), !dbg !109
  br label %53, !dbg !109

53:                                               ; preds = %50, %48
  %54 = phi i8* [ %40, %48 ], [ %52, %50 ], !dbg !109
  %55 = call i8* @_sym_build_add(i8* %49, i8* %54), !dbg !109
  br label %entry.split.split.split.split.split.split, !dbg !109

entry.split.split.split.split.split.split:        ; preds = %53, %entry.split.split.split.split
  %56 = phi i8* [ null, %entry.split.split.split.split ], [ %55, %53 ], !dbg !109
  %add2 = add nsw i32 %39, %41, !dbg !109
  %57 = icmp eq i8* null, %56, !dbg !110
  %58 = and i1 true, %57, !dbg !110
  br i1 %58, label %entry.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split, !dbg !110

entry.split.split.split.split.split.split.split:  ; preds = %entry.split.split.split.split.split.split
  %59 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !110
  %60 = call i8* @_sym_build_add(i8* %59, i8* %56), !dbg !110
  br label %entry.split.split.split.split.split.split.split.split, !dbg !110

entry.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split
  %61 = phi i8* [ null, %entry.split.split.split.split.split.split ], [ %60, %entry.split.split.split.split.split.split.split ], !dbg !110
  %add3 = add nsw i32 1, %add2, !dbg !110
  call void @_sym_write_memory(i64 ptrtoint (i32* @LED_OUT to i64), i64 4, i8* %61, i1 true), !dbg !111
  store i32 %add3, i32* @LED_OUT, align 4, !dbg !111
  %62 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @CCIE to i64), i64 4, i1 true), !dbg !112
  %63 = load i32, i32* @CCIE, align 4, !dbg !112
  call void @_sym_write_memory(i64 ptrtoint (i32* @CCTL0 to i64), i64 4, i8* %62, i1 true), !dbg !113
  store i32 %63, i32* @CCTL0, align 4, !dbg !113
  %64 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @TASSEL_2 to i64), i64 4, i1 true), !dbg !114
  %65 = load i32, i32* @TASSEL_2, align 4, !dbg !114
  %66 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @MC_2 to i64), i64 4, i1 true), !dbg !115
  %67 = load i32, i32* @MC_2, align 4, !dbg !115
  %68 = icmp eq i8* null, %64, !dbg !116
  %69 = icmp eq i8* null, %66, !dbg !116
  %70 = and i1 %68, %69, !dbg !116
  br i1 %70, label %entry.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split, !dbg !116

entry.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split
  br i1 %68, label %71, label %74, !dbg !116

71:                                               ; preds = %entry.split.split.split.split.split.split.split.split.split
  %72 = zext i32 %65 to i64, !dbg !116
  %73 = call i8* @_sym_build_integer(i64 %72, i8 32), !dbg !116
  br label %74, !dbg !116

74:                                               ; preds = %71, %entry.split.split.split.split.split.split.split.split.split
  %75 = phi i8* [ %64, %entry.split.split.split.split.split.split.split.split.split ], [ %73, %71 ], !dbg !116
  br i1 %69, label %76, label %79, !dbg !116

76:                                               ; preds = %74
  %77 = zext i32 %67 to i64, !dbg !116
  %78 = call i8* @_sym_build_integer(i64 %77, i8 32), !dbg !116
  br label %79, !dbg !116

79:                                               ; preds = %76, %74
  %80 = phi i8* [ %66, %74 ], [ %78, %76 ], !dbg !116
  %81 = call i8* @_sym_build_add(i8* %75, i8* %80), !dbg !116
  br label %entry.split.split.split.split.split.split.split.split.split.split, !dbg !116

entry.split.split.split.split.split.split.split.split.split.split: ; preds = %79, %entry.split.split.split.split.split.split.split.split
  %82 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split ], [ %81, %79 ], !dbg !116
  %add4 = add nsw i32 %65, %67, !dbg !116
  call void @_sym_write_memory(i64 ptrtoint (i32* @TACTL to i64), i64 4, i8* %82, i1 true), !dbg !117
  store i32 %add4, i32* @TACTL, align 4, !dbg !117
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !118
  store i32 0, i32* @timerCount, align 4, !dbg !118
  ret void, !dbg !119
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !120 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  %0 = load i32, i32* @WDTPW, align 4, !dbg !123
  %1 = load i32, i32* @WDTHOLD, align 4, !dbg !124
  %add = add nsw i32 %0, %1, !dbg !125
  store i32 %add, i32* @WDTCTL, align 4, !dbg !126
  %2 = load i32, i32* @LED_0, align 4, !dbg !127
  %3 = load i32, i32* @LED_1, align 4, !dbg !128
  %add1 = add nsw i32 %2, %3, !dbg !129
  store i32 %add1, i32* @LED_DIR, align 4, !dbg !130
  %4 = load i32, i32* @LED_0, align 4, !dbg !131
  %5 = load i32, i32* @LED_1, align 4, !dbg !132
  %add2 = add nsw i32 %4, %5, !dbg !133
  %add3 = add nsw i32 1, %add2, !dbg !134
  store i32 %add3, i32* @LED_OUT, align 4, !dbg !135
  %6 = load i32, i32* @CCIE, align 4, !dbg !136
  store i32 %6, i32* @CCTL0, align 4, !dbg !137
  %7 = load i32, i32* @TASSEL_2, align 4, !dbg !138
  %8 = load i32, i32* @MC_2, align 4, !dbg !139
  %add4 = add nsw i32 %7, %8, !dbg !140
  store i32 %add4, i32* @TACTL, align 4, !dbg !141
  store i32 0, i32* @timerCount, align 4, !dbg !142
  ret i32 0, !dbg !143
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
define i32 @main(i32 %0, i8** %1) #1 {
entry:
  call void @__dd4av_main__(i32 %0, i8** %1)
  ret i32 0
}

define void @__reset_global_var__() {
reset_entry:
  store i32 0, i32* @timerCount, align 4
  store i32 0, i32* @LED_0, align 4
  store i32 0, i32* @LED_1, align 4
  store i32 0, i32* @P1OUT, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @cnt5, align 4
  store i32 0, i32* @WDTPW, align 4
  store i32 0, i32* @WDTHOLD, align 4
  store i32 0, i32* @WDTCTL, align 4
  store i32 0, i32* @LED_DIR, align 4
  store i32 0, i32* @LED_OUT, align 4
  store i32 0, i32* @CCIE, align 4
  store i32 0, i32* @CCTL0, align 4
  store i32 0, i32* @TASSEL_2, align 4
  store i32 0, i32* @MC_2, align 4
  store i32 0, i32* @TACTL, align 4
  store i32 0, i32* @WDTCLT, align 4
  ret void
}

declare void @__dd4av_assert_fail__(i32, i32)

declare void @__schedule__(i32, i32, i32, i32, i8*, i32)

attributes #0 = { noinline nounwind optnone uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!46, !47, !48}
!llvm.ident = !{!49}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "timerCount", scope: !2, file: !3, line: 70, type: !45, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "blink3.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AV_NI/blink3")
!4 = !{}
!5 = !{!0, !6, !9, !11, !13, !15, !17, !19, !21, !23, !25, !27, !29, !31, !33, !35, !37, !39, !41, !43}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression())
!7 = distinct !DIGlobalVariable(name: "P1OUT", scope: !2, file: !3, line: 71, type: !8, isLocal: false, isDefinition: true)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "LED_0", scope: !2, file: !3, line: 72, type: !8, isLocal: false, isDefinition: true)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "LED_1", scope: !2, file: !3, line: 73, type: !8, isLocal: false, isDefinition: true)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(name: "WDTCLT", scope: !2, file: !3, line: 74, type: !8, isLocal: false, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "WDTPW", scope: !2, file: !3, line: 75, type: !8, isLocal: false, isDefinition: true)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "WDTCTL", scope: !2, file: !3, line: 76, type: !8, isLocal: false, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "WDTHOLD", scope: !2, file: !3, line: 77, type: !8, isLocal: false, isDefinition: true)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(name: "LED_DIR", scope: !2, file: !3, line: 78, type: !8, isLocal: false, isDefinition: true)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "LED_OUT", scope: !2, file: !3, line: 79, type: !8, isLocal: false, isDefinition: true)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "CCTL0", scope: !2, file: !3, line: 80, type: !8, isLocal: false, isDefinition: true)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(name: "CCIE", scope: !2, file: !3, line: 81, type: !8, isLocal: false, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(name: "TACTL", scope: !2, file: !3, line: 82, type: !8, isLocal: false, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "TASSEL_2", scope: !2, file: !3, line: 83, type: !8, isLocal: false, isDefinition: true)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "MC_2", scope: !2, file: !3, line: 84, type: !8, isLocal: false, isDefinition: true)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 87, type: !8, isLocal: false, isDefinition: true)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 87, type: !8, isLocal: false, isDefinition: true)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 87, type: !8, isLocal: false, isDefinition: true)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(name: "cnt4", scope: !2, file: !3, line: 87, type: !8, isLocal: false, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(name: "cnt5", scope: !2, file: !3, line: 87, type: !8, isLocal: false, isDefinition: true)
!45 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!46 = !{i32 7, !"Dwarf Version", i32 4}
!47 = !{i32 2, !"Debug Info Version", i32 3}
!48 = !{i32 1, !"wchar_size", i32 4}
!49 = !{!"clang version 12.0.1"}
!50 = distinct !DISubprogram(name: "Timer_A", scope: !3, file: !3, line: 91, type: !51, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!51 = !DISubroutineType(types: !52)
!52 = !{null}
!53 = !DILocation(line: 95, column: 19, scope: !50)
!54 = !DILocation(line: 97, column: 12, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !3, line: 97, column: 12)
!56 = !DILocation(line: 97, column: 23, scope: !55)
!57 = !DILocation(line: 97, column: 12, scope: !50)
!58 = !DILocation(line: 98, column: 22, scope: !59)
!59 = distinct !DILexicalBlock(scope: !55, file: !3, line: 97, column: 29)
!60 = !DILocation(line: 98, column: 30, scope: !59)
!61 = !DILocation(line: 98, column: 28, scope: !59)
!62 = !DILocation(line: 98, column: 19, scope: !59)
!63 = !DILocation(line: 99, column: 9, scope: !59)
!64 = !DILocation(line: 100, column: 13, scope: !50)
!65 = !DILocation(line: 102, column: 1, scope: !50)
!66 = distinct !DISubprogram(name: "Timer_B", scope: !3, file: !3, line: 105, type: !51, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!67 = !DILocation(line: 109, column: 20, scope: !66)
!68 = !DILocation(line: 111, column: 13, scope: !69)
!69 = distinct !DILexicalBlock(scope: !66, file: !3, line: 111, column: 13)
!70 = !DILocation(line: 111, column: 24, scope: !69)
!71 = !DILocation(line: 111, column: 13, scope: !66)
!72 = !DILocation(line: 112, column: 22, scope: !73)
!73 = distinct !DILexicalBlock(scope: !69, file: !3, line: 111, column: 30)
!74 = !DILocation(line: 112, column: 20, scope: !73)
!75 = !DILocation(line: 113, column: 9, scope: !73)
!76 = !DILocation(line: 114, column: 13, scope: !66)
!77 = !DILocation(line: 116, column: 1, scope: !66)
!78 = distinct !DISubprogram(name: "Timer_C", scope: !3, file: !3, line: 119, type: !51, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!79 = !DILocation(line: 123, column: 20, scope: !78)
!80 = !DILocation(line: 125, column: 13, scope: !81)
!81 = distinct !DILexicalBlock(scope: !78, file: !3, line: 125, column: 13)
!82 = !DILocation(line: 125, column: 24, scope: !81)
!83 = !DILocation(line: 125, column: 13, scope: !78)
!84 = !DILocation(line: 126, column: 22, scope: !85)
!85 = distinct !DILexicalBlock(scope: !81, file: !3, line: 125, column: 30)
!86 = !DILocation(line: 126, column: 20, scope: !85)
!87 = !DILocation(line: 127, column: 9, scope: !85)
!88 = !DILocation(line: 128, column: 13, scope: !78)
!89 = !DILocation(line: 130, column: 1, scope: !78)
!90 = distinct !DISubprogram(name: "Timer_Force", scope: !3, file: !3, line: 133, type: !51, scopeLine: 134, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!91 = !DILocation(line: 136, column: 20, scope: !90)
!92 = !DILocation(line: 137, column: 13, scope: !90)
!93 = !DILocation(line: 140, column: 1, scope: !90)
!94 = distinct !DISubprogram(name: "Timer_Reset", scope: !3, file: !3, line: 143, type: !51, scopeLine: 144, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!95 = !DILocation(line: 146, column: 20, scope: !94)
!96 = !DILocation(line: 148, column: 13, scope: !94)
!97 = !DILocation(line: 150, column: 1, scope: !94)
!98 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 151, type: !51, scopeLine: 151, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!99 = !DILocation(line: 153, column: 14, scope: !98)
!100 = !DILocation(line: 153, column: 22, scope: !98)
!101 = !DILocation(line: 153, column: 20, scope: !98)
!102 = !DILocation(line: 153, column: 12, scope: !98)
!103 = !DILocation(line: 155, column: 15, scope: !98)
!104 = !DILocation(line: 155, column: 23, scope: !98)
!105 = !DILocation(line: 155, column: 21, scope: !98)
!106 = !DILocation(line: 155, column: 13, scope: !98)
!107 = !DILocation(line: 157, column: 20, scope: !98)
!108 = !DILocation(line: 157, column: 26, scope: !98)
!109 = !DILocation(line: 157, column: 25, scope: !98)
!110 = !DILocation(line: 157, column: 17, scope: !98)
!111 = !DILocation(line: 157, column: 13, scope: !98)
!112 = !DILocation(line: 159, column: 13, scope: !98)
!113 = !DILocation(line: 159, column: 11, scope: !98)
!114 = !DILocation(line: 160, column: 13, scope: !98)
!115 = !DILocation(line: 160, column: 24, scope: !98)
!116 = !DILocation(line: 160, column: 22, scope: !98)
!117 = !DILocation(line: 160, column: 11, scope: !98)
!118 = !DILocation(line: 162, column: 16, scope: !98)
!119 = !DILocation(line: 165, column: 1, scope: !98)
!120 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 166, type: !121, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!121 = !DISubroutineType(types: !122)
!122 = !{!8}
!123 = !DILocation(line: 168, column: 14, scope: !120)
!124 = !DILocation(line: 168, column: 22, scope: !120)
!125 = !DILocation(line: 168, column: 20, scope: !120)
!126 = !DILocation(line: 168, column: 12, scope: !120)
!127 = !DILocation(line: 170, column: 15, scope: !120)
!128 = !DILocation(line: 170, column: 23, scope: !120)
!129 = !DILocation(line: 170, column: 21, scope: !120)
!130 = !DILocation(line: 170, column: 13, scope: !120)
!131 = !DILocation(line: 172, column: 20, scope: !120)
!132 = !DILocation(line: 172, column: 26, scope: !120)
!133 = !DILocation(line: 172, column: 25, scope: !120)
!134 = !DILocation(line: 172, column: 17, scope: !120)
!135 = !DILocation(line: 172, column: 13, scope: !120)
!136 = !DILocation(line: 174, column: 13, scope: !120)
!137 = !DILocation(line: 174, column: 11, scope: !120)
!138 = !DILocation(line: 175, column: 13, scope: !120)
!139 = !DILocation(line: 175, column: 24, scope: !120)
!140 = !DILocation(line: 175, column: 22, scope: !120)
!141 = !DILocation(line: 175, column: 11, scope: !120)
!142 = !DILocation(line: 177, column: 16, scope: !120)
!143 = !DILocation(line: 179, column: 5, scope: !120)
