; ModuleID = 'module_2_blink1.ll'
source_filename = "blink1.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@timerCount = dso_local global i32 0, align 4, !dbg !0
@LED_0 = dso_local global i32 0, align 4, !dbg !9
@LED_1 = dso_local global i32 0, align 4, !dbg !11
@P1OUT = dso_local global i32 0, align 4, !dbg !6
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
@cnt1 = dso_local global i32 0, align 4, !dbg !35
@cnt2 = dso_local global i32 0, align 4, !dbg !37
@cnt3 = dso_local global i32 0, align 4, !dbg !39
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [3 x void ()*] [void ()* @Timer_A, void ()* @Timer_B, void ()* @Timer_Force]
@__thread_functions__ = constant void ()** getelementptr inbounds ([3 x void ()*], [3 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 3
@__thread_priorities_internal_array = private constant [3 x i32] [i32 2, i32 2, i32 3]
@__thread_priorities__ = constant i32* getelementptr inbounds ([3 x i32], [3 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @Timer_A() #0 !dbg !46 {
entry:
  call void @_sym_notify_basic_block(i64 88386784), !dbg !49
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !49
  call void @__schedule__(i32 2, i32 95, i32 0, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !49
  %1 = load i32, i32* @timerCount, align 4, !dbg !49
  %2 = icmp eq i8* null, %0, !dbg !49
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !49

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !49
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !49
  br label %entry.split.split, !dbg !49

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !49
  %inc = add i32 %1, 1, !dbg !49
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* %5, i1 true), !dbg !49
  call void @__schedule__(i32 3, i32 95, i32 0, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !49
  store i32 %inc, i32* @timerCount, align 4, !dbg !49
  %6 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !50
  call void @__schedule__(i32 4, i32 96, i32 0, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !50
  %7 = load i32, i32* @timerCount, align 4, !dbg !50
  %8 = icmp eq i8* null, %6, !dbg !52
  br i1 %8, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !52

entry.split.split.split:                          ; preds = %entry.split.split
  %9 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !52
  %10 = call i8* @_sym_build_equal(i8* %6, i8* %9), !dbg !52
  br label %entry.split.split.split.split, !dbg !52

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %11 = phi i8* [ null, %entry.split.split ], [ %10, %entry.split.split.split ], !dbg !52
  %cmp = icmp eq i32 %7, 1, !dbg !52
  %12 = icmp eq i8* null, %11, !dbg !53
  br i1 %12, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !53

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %11, i1 %cmp, i64 88415168, i32 0, i32 0, i32 96), !dbg !53
  br label %entry.split.split.split.split.split.split, !dbg !53

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !53

if.then:                                          ; preds = %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 88412752), !dbg !54
  %13 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !54
  call void @__schedule__(i32 5, i32 97, i32 0, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !54
  %14 = load i32, i32* @LED_0, align 4, !dbg !54
  %15 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !56
  call void @__schedule__(i32 6, i32 97, i32 0, i32 0, i8* bitcast (i32* @LED_1 to i8*), i32 4), !dbg !56
  %16 = load i32, i32* @LED_1, align 4, !dbg !56
  %17 = icmp eq i8* null, %13, !dbg !57
  %18 = icmp eq i8* null, %15, !dbg !57
  %19 = and i1 %17, %18, !dbg !57
  br i1 %19, label %if.then.split.split, label %if.then.split, !dbg !57

if.then.split:                                    ; preds = %if.then
  br i1 %17, label %20, label %23, !dbg !57

20:                                               ; preds = %if.then.split
  %21 = zext i32 %14 to i64, !dbg !57
  %22 = call i8* @_sym_build_integer(i64 %21, i8 32), !dbg !57
  br label %23, !dbg !57

23:                                               ; preds = %20, %if.then.split
  %24 = phi i8* [ %13, %if.then.split ], [ %22, %20 ], !dbg !57
  br i1 %18, label %25, label %28, !dbg !57

25:                                               ; preds = %23
  %26 = zext i32 %16 to i64, !dbg !57
  %27 = call i8* @_sym_build_integer(i64 %26, i8 32), !dbg !57
  br label %28, !dbg !57

28:                                               ; preds = %25, %23
  %29 = phi i8* [ %15, %23 ], [ %27, %25 ], !dbg !57
  %30 = call i8* @_sym_build_add(i8* %24, i8* %29), !dbg !57
  br label %if.then.split.split, !dbg !57

if.then.split.split:                              ; preds = %28, %if.then
  %31 = phi i8* [ null, %if.then ], [ %30, %28 ], !dbg !57
  %add = add nsw i32 %14, %16, !dbg !57
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %31, i1 true), !dbg !58
  call void @__schedule__(i32 7, i32 97, i32 0, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !58
  store i32 %add, i32* @P1OUT, align 4, !dbg !58
  br label %if.end, !dbg !59

if.end:                                           ; preds = %if.then.split.split, %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 88412832), !dbg !60
  call void @__schedule__(i32 -1, i32 101, i32 0, i32 3, i8* null, i32 -1), !dbg !60
  ret void, !dbg !60
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @Timer_B() #0 !dbg !61 {
entry:
  call void @_sym_notify_basic_block(i64 88416064), !dbg !62
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !62
  call void @__schedule__(i32 8, i32 108, i32 1, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !62
  store i32 1, i32* @timerCount, align 4, !dbg !62
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !63
  call void @__schedule__(i32 9, i32 109, i32 1, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !63
  %1 = load i32, i32* @timerCount, align 4, !dbg !63
  %2 = icmp eq i8* null, %0, !dbg !65
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !65

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !65
  %4 = call i8* @_sym_build_equal(i8* %0, i8* %3), !dbg !65
  br label %entry.split.split, !dbg !65

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !65
  %cmp = icmp eq i32 %1, 1, !dbg !65
  %6 = icmp eq i8* null, %5, !dbg !66
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !66

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 88418224, i32 1, i32 1, i32 109), !dbg !66
  br label %entry.split.split.split.split, !dbg !66

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !66

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 88417104), !dbg !67
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !67
  call void @__schedule__(i32 10, i32 110, i32 1, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !67
  %8 = load i32, i32* @LED_0, align 4, !dbg !67
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %7, i1 true), !dbg !69
  call void @__schedule__(i32 11, i32 110, i32 1, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !69
  store i32 %8, i32* @P1OUT, align 4, !dbg !69
  br label %if.end, !dbg !70

if.end:                                           ; preds = %if.then, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 88417184), !dbg !71
  call void @__schedule__(i32 -1, i32 114, i32 1, i32 3, i8* null, i32 -1), !dbg !71
  ret void, !dbg !71
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @Timer_Force() #0 !dbg !72 {
entry:
  call void @_sym_notify_basic_block(i64 88418912), !dbg !73
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !73
  call void @__schedule__(i32 12, i32 120, i32 2, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !73
  store i32 1, i32* @timerCount, align 4, !dbg !73
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !74
  call void @__schedule__(i32 13, i32 121, i32 2, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !74
  store i32 0, i32* @timerCount, align 4, !dbg !74
  call void @__schedule__(i32 -1, i32 124, i32 2, i32 3, i8* null, i32 -1), !dbg !75
  ret void, !dbg !75
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !76 {
entry:
  call void @_sym_notify_basic_block(i64 88419984), !dbg !77
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @WDTPW to i64), i64 4, i1 true), !dbg !77
  %1 = load i32, i32* @WDTPW, align 4, !dbg !77
  %2 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @WDTHOLD to i64), i64 4, i1 true), !dbg !78
  %3 = load i32, i32* @WDTHOLD, align 4, !dbg !78
  %4 = icmp eq i8* null, %0, !dbg !79
  %5 = icmp eq i8* null, %2, !dbg !79
  %6 = and i1 %4, %5, !dbg !79
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !79

entry.split:                                      ; preds = %entry
  br i1 %4, label %7, label %10, !dbg !79

7:                                                ; preds = %entry.split
  %8 = zext i32 %1 to i64, !dbg !79
  %9 = call i8* @_sym_build_integer(i64 %8, i8 32), !dbg !79
  br label %10, !dbg !79

10:                                               ; preds = %7, %entry.split
  %11 = phi i8* [ %0, %entry.split ], [ %9, %7 ], !dbg !79
  br i1 %5, label %12, label %15, !dbg !79

12:                                               ; preds = %10
  %13 = zext i32 %3 to i64, !dbg !79
  %14 = call i8* @_sym_build_integer(i64 %13, i8 32), !dbg !79
  br label %15, !dbg !79

15:                                               ; preds = %12, %10
  %16 = phi i8* [ %2, %10 ], [ %14, %12 ], !dbg !79
  %17 = call i8* @_sym_build_add(i8* %11, i8* %16), !dbg !79
  br label %entry.split.split, !dbg !79

entry.split.split:                                ; preds = %15, %entry
  %18 = phi i8* [ null, %entry ], [ %17, %15 ], !dbg !79
  %add = add nsw i32 %1, %3, !dbg !79
  call void @_sym_write_memory(i64 ptrtoint (i32* @WDTCTL to i64), i64 4, i8* %18, i1 true), !dbg !80
  store i32 %add, i32* @WDTCTL, align 4, !dbg !80
  %19 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !81
  %20 = load i32, i32* @LED_0, align 4, !dbg !81
  %21 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !82
  %22 = load i32, i32* @LED_1, align 4, !dbg !82
  %23 = icmp eq i8* null, %19, !dbg !83
  %24 = icmp eq i8* null, %21, !dbg !83
  %25 = and i1 %23, %24, !dbg !83
  br i1 %25, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !83

entry.split.split.split:                          ; preds = %entry.split.split
  br i1 %23, label %26, label %29, !dbg !83

26:                                               ; preds = %entry.split.split.split
  %27 = zext i32 %20 to i64, !dbg !83
  %28 = call i8* @_sym_build_integer(i64 %27, i8 32), !dbg !83
  br label %29, !dbg !83

29:                                               ; preds = %26, %entry.split.split.split
  %30 = phi i8* [ %19, %entry.split.split.split ], [ %28, %26 ], !dbg !83
  br i1 %24, label %31, label %34, !dbg !83

31:                                               ; preds = %29
  %32 = zext i32 %22 to i64, !dbg !83
  %33 = call i8* @_sym_build_integer(i64 %32, i8 32), !dbg !83
  br label %34, !dbg !83

34:                                               ; preds = %31, %29
  %35 = phi i8* [ %21, %29 ], [ %33, %31 ], !dbg !83
  %36 = call i8* @_sym_build_add(i8* %30, i8* %35), !dbg !83
  br label %entry.split.split.split.split, !dbg !83

entry.split.split.split.split:                    ; preds = %34, %entry.split.split
  %37 = phi i8* [ null, %entry.split.split ], [ %36, %34 ], !dbg !83
  %add1 = add nsw i32 %20, %22, !dbg !83
  call void @_sym_write_memory(i64 ptrtoint (i32* @LED_DIR to i64), i64 4, i8* %37, i1 true), !dbg !84
  store i32 %add1, i32* @LED_DIR, align 4, !dbg !84
  %38 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !85
  %39 = load i32, i32* @LED_0, align 4, !dbg !85
  %40 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !86
  %41 = load i32, i32* @LED_1, align 4, !dbg !86
  %42 = icmp eq i8* null, %38, !dbg !87
  %43 = icmp eq i8* null, %40, !dbg !87
  %44 = and i1 %42, %43, !dbg !87
  br i1 %44, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !87

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  br i1 %42, label %45, label %48, !dbg !87

45:                                               ; preds = %entry.split.split.split.split.split
  %46 = zext i32 %39 to i64, !dbg !87
  %47 = call i8* @_sym_build_integer(i64 %46, i8 32), !dbg !87
  br label %48, !dbg !87

48:                                               ; preds = %45, %entry.split.split.split.split.split
  %49 = phi i8* [ %38, %entry.split.split.split.split.split ], [ %47, %45 ], !dbg !87
  br i1 %43, label %50, label %53, !dbg !87

50:                                               ; preds = %48
  %51 = zext i32 %41 to i64, !dbg !87
  %52 = call i8* @_sym_build_integer(i64 %51, i8 32), !dbg !87
  br label %53, !dbg !87

53:                                               ; preds = %50, %48
  %54 = phi i8* [ %40, %48 ], [ %52, %50 ], !dbg !87
  %55 = call i8* @_sym_build_add(i8* %49, i8* %54), !dbg !87
  br label %entry.split.split.split.split.split.split, !dbg !87

entry.split.split.split.split.split.split:        ; preds = %53, %entry.split.split.split.split
  %56 = phi i8* [ null, %entry.split.split.split.split ], [ %55, %53 ], !dbg !87
  %add2 = add nsw i32 %39, %41, !dbg !87
  %57 = icmp eq i8* null, %56, !dbg !88
  %58 = and i1 true, %57, !dbg !88
  br i1 %58, label %entry.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split, !dbg !88

entry.split.split.split.split.split.split.split:  ; preds = %entry.split.split.split.split.split.split
  %59 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !88
  %60 = call i8* @_sym_build_add(i8* %59, i8* %56), !dbg !88
  br label %entry.split.split.split.split.split.split.split.split, !dbg !88

entry.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split
  %61 = phi i8* [ null, %entry.split.split.split.split.split.split ], [ %60, %entry.split.split.split.split.split.split.split ], !dbg !88
  %add3 = add nsw i32 1, %add2, !dbg !88
  call void @_sym_write_memory(i64 ptrtoint (i32* @LED_OUT to i64), i64 4, i8* %61, i1 true), !dbg !89
  store i32 %add3, i32* @LED_OUT, align 4, !dbg !89
  %62 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @CCIE to i64), i64 4, i1 true), !dbg !90
  %63 = load i32, i32* @CCIE, align 4, !dbg !90
  call void @_sym_write_memory(i64 ptrtoint (i32* @CCTL0 to i64), i64 4, i8* %62, i1 true), !dbg !91
  store i32 %63, i32* @CCTL0, align 4, !dbg !91
  %64 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @TASSEL_2 to i64), i64 4, i1 true), !dbg !92
  %65 = load i32, i32* @TASSEL_2, align 4, !dbg !92
  %66 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @MC_2 to i64), i64 4, i1 true), !dbg !93
  %67 = load i32, i32* @MC_2, align 4, !dbg !93
  %68 = icmp eq i8* null, %64, !dbg !94
  %69 = icmp eq i8* null, %66, !dbg !94
  %70 = and i1 %68, %69, !dbg !94
  br i1 %70, label %entry.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split, !dbg !94

entry.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split
  br i1 %68, label %71, label %74, !dbg !94

71:                                               ; preds = %entry.split.split.split.split.split.split.split.split.split
  %72 = zext i32 %65 to i64, !dbg !94
  %73 = call i8* @_sym_build_integer(i64 %72, i8 32), !dbg !94
  br label %74, !dbg !94

74:                                               ; preds = %71, %entry.split.split.split.split.split.split.split.split.split
  %75 = phi i8* [ %64, %entry.split.split.split.split.split.split.split.split.split ], [ %73, %71 ], !dbg !94
  br i1 %69, label %76, label %79, !dbg !94

76:                                               ; preds = %74
  %77 = zext i32 %67 to i64, !dbg !94
  %78 = call i8* @_sym_build_integer(i64 %77, i8 32), !dbg !94
  br label %79, !dbg !94

79:                                               ; preds = %76, %74
  %80 = phi i8* [ %66, %74 ], [ %78, %76 ], !dbg !94
  %81 = call i8* @_sym_build_add(i8* %75, i8* %80), !dbg !94
  br label %entry.split.split.split.split.split.split.split.split.split.split, !dbg !94

entry.split.split.split.split.split.split.split.split.split.split: ; preds = %79, %entry.split.split.split.split.split.split.split.split
  %82 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split ], [ %81, %79 ], !dbg !94
  %add4 = add nsw i32 %65, %67, !dbg !94
  call void @_sym_write_memory(i64 ptrtoint (i32* @TACTL to i64), i64 4, i8* %82, i1 true), !dbg !95
  store i32 %add4, i32* @TACTL, align 4, !dbg !95
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !96
  store i32 0, i32* @timerCount, align 4, !dbg !96
  ret void, !dbg !97
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !98 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  %0 = load i32, i32* @WDTPW, align 4, !dbg !101
  %1 = load i32, i32* @WDTHOLD, align 4, !dbg !102
  %add = add nsw i32 %0, %1, !dbg !103
  store i32 %add, i32* @WDTCTL, align 4, !dbg !104
  %2 = load i32, i32* @LED_0, align 4, !dbg !105
  %3 = load i32, i32* @LED_1, align 4, !dbg !106
  %add1 = add nsw i32 %2, %3, !dbg !107
  store i32 %add1, i32* @LED_DIR, align 4, !dbg !108
  %4 = load i32, i32* @LED_0, align 4, !dbg !109
  %5 = load i32, i32* @LED_1, align 4, !dbg !110
  %add2 = add nsw i32 %4, %5, !dbg !111
  %add3 = add nsw i32 1, %add2, !dbg !112
  store i32 %add3, i32* @LED_OUT, align 4, !dbg !113
  %6 = load i32, i32* @CCIE, align 4, !dbg !114
  store i32 %6, i32* @CCTL0, align 4, !dbg !115
  %7 = load i32, i32* @TASSEL_2, align 4, !dbg !116
  %8 = load i32, i32* @MC_2, align 4, !dbg !117
  %add4 = add nsw i32 %7, %8, !dbg !118
  store i32 %add4, i32* @TACTL, align 4, !dbg !119
  store i32 0, i32* @timerCount, align 4, !dbg !120
  ret i32 0, !dbg !121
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
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt3, align 4
  ret void
}

declare void @__dd4av_assert_fail__(i32, i32)

declare void @__schedule__(i32, i32, i32, i32, i8*, i32)

attributes #0 = { noinline nounwind optnone uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!42, !43, !44}
!llvm.ident = !{!45}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "timerCount", scope: !2, file: !3, line: 70, type: !41, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "blink1.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AV_NI/blink1")
!4 = !{}
!5 = !{!0, !6, !9, !11, !13, !15, !17, !19, !21, !23, !25, !27, !29, !31, !33, !35, !37, !39}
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
!36 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 86, type: !8, isLocal: false, isDefinition: true)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 86, type: !8, isLocal: false, isDefinition: true)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 86, type: !8, isLocal: false, isDefinition: true)
!41 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!42 = !{i32 7, !"Dwarf Version", i32 4}
!43 = !{i32 2, !"Debug Info Version", i32 3}
!44 = !{i32 1, !"wchar_size", i32 4}
!45 = !{!"clang version 12.0.1"}
!46 = distinct !DISubprogram(name: "Timer_A", scope: !3, file: !3, line: 91, type: !47, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!47 = !DISubroutineType(types: !48)
!48 = !{null}
!49 = !DILocation(line: 95, column: 19, scope: !46)
!50 = !DILocation(line: 96, column: 12, scope: !51)
!51 = distinct !DILexicalBlock(scope: !46, file: !3, line: 96, column: 12)
!52 = !DILocation(line: 96, column: 23, scope: !51)
!53 = !DILocation(line: 96, column: 12, scope: !46)
!54 = !DILocation(line: 97, column: 22, scope: !55)
!55 = distinct !DILexicalBlock(scope: !51, file: !3, line: 96, column: 29)
!56 = !DILocation(line: 97, column: 30, scope: !55)
!57 = !DILocation(line: 97, column: 28, scope: !55)
!58 = !DILocation(line: 97, column: 19, scope: !55)
!59 = !DILocation(line: 98, column: 9, scope: !55)
!60 = !DILocation(line: 101, column: 1, scope: !46)
!61 = distinct !DISubprogram(name: "Timer_B", scope: !3, file: !3, line: 104, type: !47, scopeLine: 105, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!62 = !DILocation(line: 108, column: 20, scope: !61)
!63 = !DILocation(line: 109, column: 13, scope: !64)
!64 = distinct !DILexicalBlock(scope: !61, file: !3, line: 109, column: 13)
!65 = !DILocation(line: 109, column: 24, scope: !64)
!66 = !DILocation(line: 109, column: 13, scope: !61)
!67 = !DILocation(line: 110, column: 22, scope: !68)
!68 = distinct !DILexicalBlock(scope: !64, file: !3, line: 109, column: 30)
!69 = !DILocation(line: 110, column: 20, scope: !68)
!70 = !DILocation(line: 111, column: 9, scope: !68)
!71 = !DILocation(line: 114, column: 1, scope: !61)
!72 = distinct !DISubprogram(name: "Timer_Force", scope: !3, file: !3, line: 117, type: !47, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!73 = !DILocation(line: 120, column: 20, scope: !72)
!74 = !DILocation(line: 121, column: 20, scope: !72)
!75 = !DILocation(line: 124, column: 1, scope: !72)
!76 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 125, type: !47, scopeLine: 125, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!77 = !DILocation(line: 127, column: 14, scope: !76)
!78 = !DILocation(line: 127, column: 22, scope: !76)
!79 = !DILocation(line: 127, column: 20, scope: !76)
!80 = !DILocation(line: 127, column: 12, scope: !76)
!81 = !DILocation(line: 129, column: 15, scope: !76)
!82 = !DILocation(line: 129, column: 23, scope: !76)
!83 = !DILocation(line: 129, column: 21, scope: !76)
!84 = !DILocation(line: 129, column: 13, scope: !76)
!85 = !DILocation(line: 131, column: 20, scope: !76)
!86 = !DILocation(line: 131, column: 26, scope: !76)
!87 = !DILocation(line: 131, column: 25, scope: !76)
!88 = !DILocation(line: 131, column: 17, scope: !76)
!89 = !DILocation(line: 131, column: 13, scope: !76)
!90 = !DILocation(line: 133, column: 13, scope: !76)
!91 = !DILocation(line: 133, column: 11, scope: !76)
!92 = !DILocation(line: 134, column: 13, scope: !76)
!93 = !DILocation(line: 134, column: 24, scope: !76)
!94 = !DILocation(line: 134, column: 22, scope: !76)
!95 = !DILocation(line: 134, column: 11, scope: !76)
!96 = !DILocation(line: 136, column: 16, scope: !76)
!97 = !DILocation(line: 139, column: 1, scope: !76)
!98 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 140, type: !99, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!99 = !DISubroutineType(types: !100)
!100 = !{!8}
!101 = !DILocation(line: 143, column: 14, scope: !98)
!102 = !DILocation(line: 143, column: 22, scope: !98)
!103 = !DILocation(line: 143, column: 20, scope: !98)
!104 = !DILocation(line: 143, column: 12, scope: !98)
!105 = !DILocation(line: 145, column: 15, scope: !98)
!106 = !DILocation(line: 145, column: 23, scope: !98)
!107 = !DILocation(line: 145, column: 21, scope: !98)
!108 = !DILocation(line: 145, column: 13, scope: !98)
!109 = !DILocation(line: 147, column: 20, scope: !98)
!110 = !DILocation(line: 147, column: 26, scope: !98)
!111 = !DILocation(line: 147, column: 25, scope: !98)
!112 = !DILocation(line: 147, column: 17, scope: !98)
!113 = !DILocation(line: 147, column: 13, scope: !98)
!114 = !DILocation(line: 149, column: 13, scope: !98)
!115 = !DILocation(line: 149, column: 11, scope: !98)
!116 = !DILocation(line: 150, column: 13, scope: !98)
!117 = !DILocation(line: 150, column: 24, scope: !98)
!118 = !DILocation(line: 150, column: 22, scope: !98)
!119 = !DILocation(line: 150, column: 11, scope: !98)
!120 = !DILocation(line: 152, column: 16, scope: !98)
!121 = !DILocation(line: 154, column: 5, scope: !98)
