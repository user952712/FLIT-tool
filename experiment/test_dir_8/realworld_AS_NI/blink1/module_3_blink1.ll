; ModuleID = 'module_2_blink1.ll'
source_filename = "blink1.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@timerCount = dso_local global i32 0, align 4, !dbg !0
@LED_0 = dso_local global i32 0, align 4, !dbg !9
@LED_1 = dso_local global i32 0, align 4, !dbg !11
@P1OUT = dso_local global i32 0, align 4, !dbg !6
@cnt1 = dso_local global i32 0, align 4, !dbg !35
@cnt2 = dso_local global i32 0, align 4, !dbg !37
@.str = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.1 = private unnamed_addr constant [9 x i8] c"blink1.c\00", align 1
@__PRETTY_FUNCTION__.isr1 = private unnamed_addr constant [12 x i8] c"void isr1()\00", align 1
@cnt3 = dso_local global i32 0, align 4, !dbg !39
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
@__thread_func_internal_array = private constant [2 x void ()*] [void ()* @isr1, void ()* @task_main]
@__thread_functions__ = constant void ()** getelementptr inbounds ([2 x void ()*], [2 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 2
@__thread_priorities_internal_array = private constant [2 x i32] [i32 1, i32 0]
@__thread_priorities__ = constant i32* getelementptr inbounds ([2 x i32], [2 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_main() #0 !dbg !46 {
entry:
  call void @_sym_notify_basic_block(i64 92177712), !dbg !49
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !49
  call void @__schedule__(i32 5, i32 104, i32 1, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !49
  store i32 1, i32* @timerCount, align 4, !dbg !49
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !50
  call void @__schedule__(i32 6, i32 109, i32 1, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !50
  %1 = load i32, i32* @timerCount, align 4, !dbg !50
  %2 = icmp eq i8* null, %0, !dbg !52
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !52

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !52
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !52
  br label %entry.split.split, !dbg !52

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !52
  %cmp = icmp ne i32 %1, 0, !dbg !52
  %6 = icmp eq i8* null, %5, !dbg !53
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !53

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 92206992, i32 0, i32 1, i32 109), !dbg !53
  br label %entry.split.split.split.split, !dbg !53

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !53

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 92206128), !dbg !54
  br label %if.end, !dbg !54

if.end:                                           ; preds = %if.then, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 92206208), !dbg !56
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !56
  call void @__schedule__(i32 7, i32 112, i32 1, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !56
  %8 = load i32, i32* @timerCount, align 4, !dbg !56
  %9 = icmp eq i8* null, %7, !dbg !58
  br i1 %9, label %if.end.split.split, label %if.end.split, !dbg !58

if.end.split:                                     ; preds = %if.end
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !58
  %11 = call i8* @_sym_build_equal(i8* %7, i8* %10), !dbg !58
  br label %if.end.split.split, !dbg !58

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %12 = phi i8* [ null, %if.end ], [ %11, %if.end.split ], !dbg !58
  %cmp1 = icmp eq i32 %8, 0, !dbg !58
  %13 = icmp eq i8* null, %12, !dbg !59
  br i1 %13, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !59

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %cmp1, i64 92207632, i32 1, i32 1, i32 112), !dbg !59
  br label %if.end.split.split.split.split, !dbg !59

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !59

if.then2:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 92206288), !dbg !60
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !60
  call void @__schedule__(i32 8, i32 113, i32 1, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !60
  %15 = load i32, i32* @LED_0, align 4, !dbg !60
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !62
  call void @__schedule__(i32 9, i32 113, i32 1, i32 0, i8* bitcast (i32* @LED_1 to i8*), i32 4), !dbg !62
  %17 = load i32, i32* @LED_1, align 4, !dbg !62
  %18 = icmp eq i8* null, %14, !dbg !63
  %19 = icmp eq i8* null, %16, !dbg !63
  %20 = and i1 %18, %19, !dbg !63
  br i1 %20, label %if.then2.split.split, label %if.then2.split, !dbg !63

if.then2.split:                                   ; preds = %if.then2
  br i1 %18, label %21, label %24, !dbg !63

21:                                               ; preds = %if.then2.split
  %22 = zext i32 %15 to i64, !dbg !63
  %23 = call i8* @_sym_build_integer(i64 %22, i8 32), !dbg !63
  br label %24, !dbg !63

24:                                               ; preds = %21, %if.then2.split
  %25 = phi i8* [ %14, %if.then2.split ], [ %23, %21 ], !dbg !63
  br i1 %19, label %26, label %29, !dbg !63

26:                                               ; preds = %24
  %27 = zext i32 %17 to i64, !dbg !63
  %28 = call i8* @_sym_build_integer(i64 %27, i8 32), !dbg !63
  br label %29, !dbg !63

29:                                               ; preds = %26, %24
  %30 = phi i8* [ %16, %24 ], [ %28, %26 ], !dbg !63
  %31 = call i8* @_sym_build_add(i8* %25, i8* %30), !dbg !63
  br label %if.then2.split.split, !dbg !63

if.then2.split.split:                             ; preds = %29, %if.then2
  %32 = phi i8* [ null, %if.then2 ], [ %31, %29 ], !dbg !63
  %add = add nsw i32 %15, %17, !dbg !63
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %32, i1 true), !dbg !64
  call void @__schedule__(i32 10, i32 113, i32 1, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !64
  store i32 %add, i32* @P1OUT, align 4, !dbg !64
  br label %if.end3, !dbg !65

if.end3:                                          ; preds = %if.then2.split.split, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 92206368), !dbg !66
  %33 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !66
  call void @__schedule__(i32 11, i32 115, i32 1, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !66
  %34 = load i32, i32* @cnt1, align 4, !dbg !66
  %35 = icmp eq i8* null, %33, !dbg !66
  br i1 %35, label %if.end3.split.split, label %if.end3.split, !dbg !66

if.end3.split:                                    ; preds = %if.end3
  %36 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !66
  %37 = call i8* @_sym_build_add(i8* %33, i8* %36), !dbg !66
  br label %if.end3.split.split, !dbg !66

if.end3.split.split:                              ; preds = %if.end3.split, %if.end3
  %38 = phi i8* [ null, %if.end3 ], [ %37, %if.end3.split ], !dbg !66
  %inc = add nsw i32 %34, 1, !dbg !66
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %38, i1 true), !dbg !66
  call void @__schedule__(i32 12, i32 115, i32 1, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !66
  store i32 %inc, i32* @cnt1, align 4, !dbg !66
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !67
  call void @__schedule__(i32 13, i32 125, i32 1, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !67
  store i32 1, i32* @timerCount, align 4, !dbg !67
  %39 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !70
  call void @__schedule__(i32 14, i32 129, i32 1, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !70
  %40 = load i32, i32* @timerCount, align 4, !dbg !70
  %41 = icmp eq i8* null, %39, !dbg !72
  br i1 %41, label %if.end3.split.split.split.split, label %if.end3.split.split.split, !dbg !72

if.end3.split.split.split:                        ; preds = %if.end3.split.split
  %42 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !72
  %43 = call i8* @_sym_build_not_equal(i8* %39, i8* %42), !dbg !72
  br label %if.end3.split.split.split.split, !dbg !72

if.end3.split.split.split.split:                  ; preds = %if.end3.split.split.split, %if.end3.split.split
  %44 = phi i8* [ null, %if.end3.split.split ], [ %43, %if.end3.split.split.split ], !dbg !72
  %cmp.i = icmp ne i32 %40, 0, !dbg !72
  %45 = icmp eq i8* null, %44, !dbg !73
  br i1 %45, label %if.end3.split.split.split.split.split.split, label %if.end3.split.split.split.split.split, !dbg !73

if.end3.split.split.split.split.split:            ; preds = %if.end3.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %44, i1 %cmp.i, i64 92319904, i32 2, i32 1, i32 129), !dbg !73
  br label %if.end3.split.split.split.split.split.split, !dbg !73

if.end3.split.split.split.split.split.split:      ; preds = %if.end3.split.split.split.split.split, %if.end3.split.split.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !73

if.then.i:                                        ; preds = %if.end3.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 92333904), !dbg !74
  br label %if.end.i, !dbg !74

if.end.i:                                         ; preds = %if.then.i, %if.end3.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 92320160), !dbg !76
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !76
  call void @__schedule__(i32 15, i32 132, i32 1, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !76
  %47 = load i32, i32* @timerCount, align 4, !dbg !76
  %48 = icmp eq i8* null, %46, !dbg !78
  br i1 %48, label %if.end.i.split.split, label %if.end.i.split, !dbg !78

if.end.i.split:                                   ; preds = %if.end.i
  %49 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !78
  %50 = call i8* @_sym_build_equal(i8* %46, i8* %49), !dbg !78
  br label %if.end.i.split.split, !dbg !78

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %51 = phi i8* [ null, %if.end.i ], [ %50, %if.end.i.split ], !dbg !78
  %cmp1.i = icmp eq i32 %47, 0, !dbg !78
  %52 = icmp eq i8* null, %51, !dbg !79
  br i1 %52, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !79

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %51, i1 %cmp1.i, i64 92332816, i32 3, i32 1, i32 132), !dbg !79
  br label %if.end.i.split.split.split.split, !dbg !79

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %Timer_B_isr.exit, !dbg !79

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 92333456), !dbg !80
  %53 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !80
  call void @__schedule__(i32 16, i32 133, i32 1, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !80
  %54 = load i32, i32* @LED_0, align 4, !dbg !80
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %53, i1 true), !dbg !82
  call void @__schedule__(i32 17, i32 133, i32 1, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !82
  store i32 %54, i32* @P1OUT, align 4, !dbg !82
  br label %Timer_B_isr.exit, !dbg !83

Timer_B_isr.exit:                                 ; preds = %if.then2.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 92324112), !dbg !84
  %55 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !84
  call void @__schedule__(i32 18, i32 135, i32 1, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !84
  %56 = load i32, i32* @cnt2, align 4, !dbg !84
  %57 = icmp eq i8* null, %55, !dbg !84
  br i1 %57, label %Timer_B_isr.exit.split.split, label %Timer_B_isr.exit.split, !dbg !84

Timer_B_isr.exit.split:                           ; preds = %Timer_B_isr.exit
  %58 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !84
  %59 = call i8* @_sym_build_add(i8* %55, i8* %58), !dbg !84
  br label %Timer_B_isr.exit.split.split, !dbg !84

Timer_B_isr.exit.split.split:                     ; preds = %Timer_B_isr.exit.split, %Timer_B_isr.exit
  %60 = phi i8* [ null, %Timer_B_isr.exit ], [ %59, %Timer_B_isr.exit.split ], !dbg !84
  %inc.i = add nsw i32 %56, 1, !dbg !84
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %60, i1 true), !dbg !84
  call void @__schedule__(i32 19, i32 135, i32 1, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !84
  store i32 %inc.i, i32* @cnt2, align 4, !dbg !84
  call void @__schedule__(i32 -1, i32 118, i32 1, i32 3, i8* null, i32 -1), !dbg !85
  ret void, !dbg !85
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @Timer_B_isr() #0 !dbg !68 {
entry:
  store i32 1, i32* @timerCount, align 4, !dbg !86
  %0 = load i32, i32* @timerCount, align 4, !dbg !87
  %cmp = icmp ne i32 %0, 0, !dbg !88
  br i1 %cmp, label %if.then, label %if.end, !dbg !89

if.then:                                          ; preds = %entry
  br label %if.end, !dbg !90

if.end:                                           ; preds = %if.then, %entry
  %1 = load i32, i32* @timerCount, align 4, !dbg !91
  %cmp1 = icmp eq i32 %1, 0, !dbg !92
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !93

if.then2:                                         ; preds = %if.end
  %2 = load i32, i32* @LED_0, align 4, !dbg !94
  store i32 %2, i32* @P1OUT, align 4, !dbg !95
  br label %if.end3, !dbg !96

if.end3:                                          ; preds = %if.then2, %if.end
  %3 = load i32, i32* @cnt2, align 4, !dbg !97
  %inc = add nsw i32 %3, 1, !dbg !97
  store i32 %inc, i32* @cnt2, align 4, !dbg !97
  ret void, !dbg !98
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr1() #0 !dbg !99 {
entry:
  call void @_sym_notify_basic_block(i64 92213200), !dbg !100
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !100
  call void @__schedule__(i32 20, i32 146, i32 0, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !100
  store i32 0, i32* @timerCount, align 4, !dbg !100
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !101
  call void @__schedule__(i32 21, i32 147, i32 0, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !101
  %1 = load i32, i32* @timerCount, align 4, !dbg !101
  %2 = icmp eq i8* null, %0, !dbg !103
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !103

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !103
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !103
  br label %entry.split.split, !dbg !103

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !103
  %cmp = icmp ne i32 %1, 0, !dbg !103
  %6 = icmp eq i8* null, %5, !dbg !104
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !104

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 92216608, i32 4, i32 0, i32 147), !dbg !104
  br label %entry.split.split.split.split, !dbg !104

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !104

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 92213824), !dbg !105
  call void @_sym_notify_call(i64 92189232), !dbg !105
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !105
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !105
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !105
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !105
  call void @__dd4av_assert_fail__(i32 148, i32 0), !dbg !105
  call void @_sym_notify_ret(i64 92189232), !dbg !105
  unreachable, !dbg !105

if.end:                                           ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 92213904), !dbg !109
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !109
  call void @__schedule__(i32 22, i32 150, i32 0, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !109
  store i32 1, i32* @timerCount, align 4, !dbg !109
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !110
  call void @__schedule__(i32 23, i32 151, i32 0, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !110
  %8 = load i32, i32* @cnt3, align 4, !dbg !110
  %9 = icmp eq i8* null, %7, !dbg !110
  br i1 %9, label %if.end.split.split, label %if.end.split, !dbg !110

if.end.split:                                     ; preds = %if.end
  %10 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !110
  %11 = call i8* @_sym_build_add(i8* %7, i8* %10), !dbg !110
  br label %if.end.split.split, !dbg !110

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %12 = phi i8* [ null, %if.end ], [ %11, %if.end.split ], !dbg !110
  %inc = add nsw i32 %8, 1, !dbg !110
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %12, i1 true), !dbg !110
  call void @__schedule__(i32 24, i32 151, i32 0, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !110
  store i32 %inc, i32* @cnt3, align 4, !dbg !110
  call void @__schedule__(i32 -1, i32 153, i32 0, i32 3, i8* null, i32 -1), !dbg !111
  ret void, !dbg !111
}

; Function Attrs: noreturn nounwind
declare dso_local void @__assert_fail(i8*, i8*, i32, i8*) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !112 {
entry:
  call void @_sym_notify_basic_block(i64 92217552), !dbg !113
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @WDTPW to i64), i64 4, i1 true), !dbg !113
  %1 = load i32, i32* @WDTPW, align 4, !dbg !113
  %2 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @WDTHOLD to i64), i64 4, i1 true), !dbg !114
  %3 = load i32, i32* @WDTHOLD, align 4, !dbg !114
  %4 = icmp eq i8* null, %0, !dbg !115
  %5 = icmp eq i8* null, %2, !dbg !115
  %6 = and i1 %4, %5, !dbg !115
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !115

entry.split:                                      ; preds = %entry
  br i1 %4, label %7, label %10, !dbg !115

7:                                                ; preds = %entry.split
  %8 = zext i32 %1 to i64, !dbg !115
  %9 = call i8* @_sym_build_integer(i64 %8, i8 32), !dbg !115
  br label %10, !dbg !115

10:                                               ; preds = %7, %entry.split
  %11 = phi i8* [ %0, %entry.split ], [ %9, %7 ], !dbg !115
  br i1 %5, label %12, label %15, !dbg !115

12:                                               ; preds = %10
  %13 = zext i32 %3 to i64, !dbg !115
  %14 = call i8* @_sym_build_integer(i64 %13, i8 32), !dbg !115
  br label %15, !dbg !115

15:                                               ; preds = %12, %10
  %16 = phi i8* [ %2, %10 ], [ %14, %12 ], !dbg !115
  %17 = call i8* @_sym_build_add(i8* %11, i8* %16), !dbg !115
  br label %entry.split.split, !dbg !115

entry.split.split:                                ; preds = %15, %entry
  %18 = phi i8* [ null, %entry ], [ %17, %15 ], !dbg !115
  %add = add nsw i32 %1, %3, !dbg !115
  call void @_sym_write_memory(i64 ptrtoint (i32* @WDTCTL to i64), i64 4, i8* %18, i1 true), !dbg !116
  store i32 %add, i32* @WDTCTL, align 4, !dbg !116
  %19 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !117
  %20 = load i32, i32* @LED_0, align 4, !dbg !117
  %21 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !118
  %22 = load i32, i32* @LED_1, align 4, !dbg !118
  %23 = icmp eq i8* null, %19, !dbg !119
  %24 = icmp eq i8* null, %21, !dbg !119
  %25 = and i1 %23, %24, !dbg !119
  br i1 %25, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !119

entry.split.split.split:                          ; preds = %entry.split.split
  br i1 %23, label %26, label %29, !dbg !119

26:                                               ; preds = %entry.split.split.split
  %27 = zext i32 %20 to i64, !dbg !119
  %28 = call i8* @_sym_build_integer(i64 %27, i8 32), !dbg !119
  br label %29, !dbg !119

29:                                               ; preds = %26, %entry.split.split.split
  %30 = phi i8* [ %19, %entry.split.split.split ], [ %28, %26 ], !dbg !119
  br i1 %24, label %31, label %34, !dbg !119

31:                                               ; preds = %29
  %32 = zext i32 %22 to i64, !dbg !119
  %33 = call i8* @_sym_build_integer(i64 %32, i8 32), !dbg !119
  br label %34, !dbg !119

34:                                               ; preds = %31, %29
  %35 = phi i8* [ %21, %29 ], [ %33, %31 ], !dbg !119
  %36 = call i8* @_sym_build_add(i8* %30, i8* %35), !dbg !119
  br label %entry.split.split.split.split, !dbg !119

entry.split.split.split.split:                    ; preds = %34, %entry.split.split
  %37 = phi i8* [ null, %entry.split.split ], [ %36, %34 ], !dbg !119
  %add1 = add nsw i32 %20, %22, !dbg !119
  call void @_sym_write_memory(i64 ptrtoint (i32* @LED_DIR to i64), i64 4, i8* %37, i1 true), !dbg !120
  store i32 %add1, i32* @LED_DIR, align 4, !dbg !120
  %38 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !121
  %39 = load i32, i32* @LED_0, align 4, !dbg !121
  %40 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !122
  %41 = load i32, i32* @LED_1, align 4, !dbg !122
  %42 = icmp eq i8* null, %38, !dbg !123
  %43 = icmp eq i8* null, %40, !dbg !123
  %44 = and i1 %42, %43, !dbg !123
  br i1 %44, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !123

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  br i1 %42, label %45, label %48, !dbg !123

45:                                               ; preds = %entry.split.split.split.split.split
  %46 = zext i32 %39 to i64, !dbg !123
  %47 = call i8* @_sym_build_integer(i64 %46, i8 32), !dbg !123
  br label %48, !dbg !123

48:                                               ; preds = %45, %entry.split.split.split.split.split
  %49 = phi i8* [ %38, %entry.split.split.split.split.split ], [ %47, %45 ], !dbg !123
  br i1 %43, label %50, label %53, !dbg !123

50:                                               ; preds = %48
  %51 = zext i32 %41 to i64, !dbg !123
  %52 = call i8* @_sym_build_integer(i64 %51, i8 32), !dbg !123
  br label %53, !dbg !123

53:                                               ; preds = %50, %48
  %54 = phi i8* [ %40, %48 ], [ %52, %50 ], !dbg !123
  %55 = call i8* @_sym_build_add(i8* %49, i8* %54), !dbg !123
  br label %entry.split.split.split.split.split.split, !dbg !123

entry.split.split.split.split.split.split:        ; preds = %53, %entry.split.split.split.split
  %56 = phi i8* [ null, %entry.split.split.split.split ], [ %55, %53 ], !dbg !123
  %add2 = add nsw i32 %39, %41, !dbg !123
  %57 = icmp eq i8* null, %56, !dbg !124
  %58 = and i1 true, %57, !dbg !124
  br i1 %58, label %entry.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split, !dbg !124

entry.split.split.split.split.split.split.split:  ; preds = %entry.split.split.split.split.split.split
  %59 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !124
  %60 = call i8* @_sym_build_add(i8* %59, i8* %56), !dbg !124
  br label %entry.split.split.split.split.split.split.split.split, !dbg !124

entry.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split
  %61 = phi i8* [ null, %entry.split.split.split.split.split.split ], [ %60, %entry.split.split.split.split.split.split.split ], !dbg !124
  %add3 = add nsw i32 1, %add2, !dbg !124
  call void @_sym_write_memory(i64 ptrtoint (i32* @LED_OUT to i64), i64 4, i8* %61, i1 true), !dbg !125
  store i32 %add3, i32* @LED_OUT, align 4, !dbg !125
  %62 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @CCIE to i64), i64 4, i1 true), !dbg !126
  %63 = load i32, i32* @CCIE, align 4, !dbg !126
  call void @_sym_write_memory(i64 ptrtoint (i32* @CCTL0 to i64), i64 4, i8* %62, i1 true), !dbg !127
  store i32 %63, i32* @CCTL0, align 4, !dbg !127
  %64 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @TASSEL_2 to i64), i64 4, i1 true), !dbg !128
  %65 = load i32, i32* @TASSEL_2, align 4, !dbg !128
  %66 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @MC_2 to i64), i64 4, i1 true), !dbg !129
  %67 = load i32, i32* @MC_2, align 4, !dbg !129
  %68 = icmp eq i8* null, %64, !dbg !130
  %69 = icmp eq i8* null, %66, !dbg !130
  %70 = and i1 %68, %69, !dbg !130
  br i1 %70, label %entry.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split, !dbg !130

entry.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split
  br i1 %68, label %71, label %74, !dbg !130

71:                                               ; preds = %entry.split.split.split.split.split.split.split.split.split
  %72 = zext i32 %65 to i64, !dbg !130
  %73 = call i8* @_sym_build_integer(i64 %72, i8 32), !dbg !130
  br label %74, !dbg !130

74:                                               ; preds = %71, %entry.split.split.split.split.split.split.split.split.split
  %75 = phi i8* [ %64, %entry.split.split.split.split.split.split.split.split.split ], [ %73, %71 ], !dbg !130
  br i1 %69, label %76, label %79, !dbg !130

76:                                               ; preds = %74
  %77 = zext i32 %67 to i64, !dbg !130
  %78 = call i8* @_sym_build_integer(i64 %77, i8 32), !dbg !130
  br label %79, !dbg !130

79:                                               ; preds = %76, %74
  %80 = phi i8* [ %66, %74 ], [ %78, %76 ], !dbg !130
  %81 = call i8* @_sym_build_add(i8* %75, i8* %80), !dbg !130
  br label %entry.split.split.split.split.split.split.split.split.split.split, !dbg !130

entry.split.split.split.split.split.split.split.split.split.split: ; preds = %79, %entry.split.split.split.split.split.split.split.split
  %82 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split ], [ %81, %79 ], !dbg !130
  %add4 = add nsw i32 %65, %67, !dbg !130
  call void @_sym_write_memory(i64 ptrtoint (i32* @TACTL to i64), i64 4, i8* %82, i1 true), !dbg !131
  store i32 %add4, i32* @TACTL, align 4, !dbg !131
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !132
  store i32 0, i32* @timerCount, align 4, !dbg !132
  ret void, !dbg !133
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !134 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  %0 = load i32, i32* @WDTPW, align 4, !dbg !137
  %1 = load i32, i32* @WDTHOLD, align 4, !dbg !138
  %add = add nsw i32 %0, %1, !dbg !139
  store i32 %add, i32* @WDTCTL, align 4, !dbg !140
  %2 = load i32, i32* @LED_0, align 4, !dbg !141
  %3 = load i32, i32* @LED_1, align 4, !dbg !142
  %add1 = add nsw i32 %2, %3, !dbg !143
  store i32 %add1, i32* @LED_DIR, align 4, !dbg !144
  %4 = load i32, i32* @LED_0, align 4, !dbg !145
  %5 = load i32, i32* @LED_1, align 4, !dbg !146
  %add2 = add nsw i32 %4, %5, !dbg !147
  %add3 = add nsw i32 1, %add2, !dbg !148
  store i32 %add3, i32* @LED_OUT, align 4, !dbg !149
  %6 = load i32, i32* @CCIE, align 4, !dbg !150
  store i32 %6, i32* @CCTL0, align 4, !dbg !151
  %7 = load i32, i32* @TASSEL_2, align 4, !dbg !152
  %8 = load i32, i32* @MC_2, align 4, !dbg !153
  %add4 = add nsw i32 %7, %8, !dbg !154
  store i32 %add4, i32* @TACTL, align 4, !dbg !155
  store i32 0, i32* @timerCount, align 4, !dbg !156
  ret i32 0, !dbg !157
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
define i32 @main(i32 %0, i8** %1) #2 {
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
attributes #1 = { noreturn nounwind "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!42, !43, !44}
!llvm.ident = !{!45}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "timerCount", scope: !2, file: !3, line: 71, type: !41, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "blink1.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AS_NI/blink1")
!4 = !{}
!5 = !{!0, !6, !9, !11, !13, !15, !17, !19, !21, !23, !25, !27, !29, !31, !33, !35, !37, !39}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression())
!7 = distinct !DIGlobalVariable(name: "P1OUT", scope: !2, file: !3, line: 72, type: !8, isLocal: false, isDefinition: true)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "LED_0", scope: !2, file: !3, line: 73, type: !8, isLocal: false, isDefinition: true)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "LED_1", scope: !2, file: !3, line: 74, type: !8, isLocal: false, isDefinition: true)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(name: "WDTCLT", scope: !2, file: !3, line: 75, type: !8, isLocal: false, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "WDTPW", scope: !2, file: !3, line: 76, type: !8, isLocal: false, isDefinition: true)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "WDTCTL", scope: !2, file: !3, line: 77, type: !8, isLocal: false, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "WDTHOLD", scope: !2, file: !3, line: 78, type: !8, isLocal: false, isDefinition: true)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(name: "LED_DIR", scope: !2, file: !3, line: 79, type: !8, isLocal: false, isDefinition: true)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "LED_OUT", scope: !2, file: !3, line: 80, type: !8, isLocal: false, isDefinition: true)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "CCTL0", scope: !2, file: !3, line: 81, type: !8, isLocal: false, isDefinition: true)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(name: "CCIE", scope: !2, file: !3, line: 82, type: !8, isLocal: false, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(name: "TACTL", scope: !2, file: !3, line: 83, type: !8, isLocal: false, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "TASSEL_2", scope: !2, file: !3, line: 84, type: !8, isLocal: false, isDefinition: true)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "MC_2", scope: !2, file: !3, line: 85, type: !8, isLocal: false, isDefinition: true)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 87, type: !8, isLocal: false, isDefinition: true)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 87, type: !8, isLocal: false, isDefinition: true)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 87, type: !8, isLocal: false, isDefinition: true)
!41 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!42 = !{i32 7, !"Dwarf Version", i32 4}
!43 = !{i32 2, !"Debug Info Version", i32 3}
!44 = !{i32 1, !"wchar_size", i32 4}
!45 = !{!"clang version 12.0.1"}
!46 = distinct !DISubprogram(name: "task_main", scope: !3, file: !3, line: 98, type: !47, scopeLine: 99, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!47 = !DISubroutineType(types: !48)
!48 = !{null}
!49 = !DILocation(line: 104, column: 20, scope: !46)
!50 = !DILocation(line: 109, column: 13, scope: !51)
!51 = distinct !DILexicalBlock(scope: !46, file: !3, line: 109, column: 13)
!52 = !DILocation(line: 109, column: 24, scope: !51)
!53 = !DILocation(line: 109, column: 13, scope: !46)
!54 = !DILocation(line: 111, column: 9, scope: !55)
!55 = distinct !DILexicalBlock(scope: !51, file: !3, line: 109, column: 30)
!56 = !DILocation(line: 112, column: 12, scope: !57)
!57 = distinct !DILexicalBlock(scope: !46, file: !3, line: 112, column: 12)
!58 = !DILocation(line: 112, column: 23, scope: !57)
!59 = !DILocation(line: 112, column: 12, scope: !46)
!60 = !DILocation(line: 113, column: 22, scope: !61)
!61 = distinct !DILexicalBlock(scope: !57, file: !3, line: 112, column: 29)
!62 = !DILocation(line: 113, column: 30, scope: !61)
!63 = !DILocation(line: 113, column: 28, scope: !61)
!64 = !DILocation(line: 113, column: 19, scope: !61)
!65 = !DILocation(line: 114, column: 9, scope: !61)
!66 = !DILocation(line: 115, column: 13, scope: !46)
!67 = !DILocation(line: 125, column: 20, scope: !68, inlinedAt: !69)
!68 = distinct !DISubprogram(name: "Timer_B_isr", scope: !3, file: !3, line: 121, type: !47, scopeLine: 122, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!69 = distinct !DILocation(line: 117, column: 5, scope: !46)
!70 = !DILocation(line: 129, column: 13, scope: !71, inlinedAt: !69)
!71 = distinct !DILexicalBlock(scope: !68, file: !3, line: 129, column: 13)
!72 = !DILocation(line: 129, column: 24, scope: !71, inlinedAt: !69)
!73 = !DILocation(line: 129, column: 13, scope: !68, inlinedAt: !69)
!74 = !DILocation(line: 131, column: 9, scope: !75, inlinedAt: !69)
!75 = distinct !DILexicalBlock(scope: !71, file: !3, line: 129, column: 30)
!76 = !DILocation(line: 132, column: 13, scope: !77, inlinedAt: !69)
!77 = distinct !DILexicalBlock(scope: !68, file: !3, line: 132, column: 13)
!78 = !DILocation(line: 132, column: 24, scope: !77, inlinedAt: !69)
!79 = !DILocation(line: 132, column: 13, scope: !68, inlinedAt: !69)
!80 = !DILocation(line: 133, column: 22, scope: !81, inlinedAt: !69)
!81 = distinct !DILexicalBlock(scope: !77, file: !3, line: 132, column: 30)
!82 = !DILocation(line: 133, column: 20, scope: !81, inlinedAt: !69)
!83 = !DILocation(line: 134, column: 9, scope: !81, inlinedAt: !69)
!84 = !DILocation(line: 135, column: 13, scope: !68, inlinedAt: !69)
!85 = !DILocation(line: 118, column: 1, scope: !46)
!86 = !DILocation(line: 125, column: 20, scope: !68)
!87 = !DILocation(line: 129, column: 13, scope: !71)
!88 = !DILocation(line: 129, column: 24, scope: !71)
!89 = !DILocation(line: 129, column: 13, scope: !68)
!90 = !DILocation(line: 131, column: 9, scope: !75)
!91 = !DILocation(line: 132, column: 13, scope: !77)
!92 = !DILocation(line: 132, column: 24, scope: !77)
!93 = !DILocation(line: 132, column: 13, scope: !68)
!94 = !DILocation(line: 133, column: 22, scope: !81)
!95 = !DILocation(line: 133, column: 20, scope: !81)
!96 = !DILocation(line: 134, column: 9, scope: !81)
!97 = !DILocation(line: 135, column: 13, scope: !68)
!98 = !DILocation(line: 137, column: 1, scope: !68)
!99 = distinct !DISubprogram(name: "isr1", scope: !3, file: !3, line: 141, type: !47, scopeLine: 142, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!100 = !DILocation(line: 146, column: 20, scope: !99)
!101 = !DILocation(line: 147, column: 13, scope: !102)
!102 = distinct !DILexicalBlock(scope: !99, file: !3, line: 147, column: 13)
!103 = !DILocation(line: 147, column: 24, scope: !102)
!104 = !DILocation(line: 147, column: 13, scope: !99)
!105 = !DILocation(line: 148, column: 13, scope: !106)
!106 = distinct !DILexicalBlock(scope: !107, file: !3, line: 148, column: 13)
!107 = distinct !DILexicalBlock(scope: !108, file: !3, line: 148, column: 13)
!108 = distinct !DILexicalBlock(scope: !102, file: !3, line: 147, column: 30)
!109 = !DILocation(line: 150, column: 20, scope: !99)
!110 = !DILocation(line: 151, column: 13, scope: !99)
!111 = !DILocation(line: 153, column: 1, scope: !99)
!112 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 154, type: !47, scopeLine: 154, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!113 = !DILocation(line: 155, column: 14, scope: !112)
!114 = !DILocation(line: 155, column: 22, scope: !112)
!115 = !DILocation(line: 155, column: 20, scope: !112)
!116 = !DILocation(line: 155, column: 12, scope: !112)
!117 = !DILocation(line: 157, column: 15, scope: !112)
!118 = !DILocation(line: 157, column: 23, scope: !112)
!119 = !DILocation(line: 157, column: 21, scope: !112)
!120 = !DILocation(line: 157, column: 13, scope: !112)
!121 = !DILocation(line: 159, column: 20, scope: !112)
!122 = !DILocation(line: 159, column: 26, scope: !112)
!123 = !DILocation(line: 159, column: 25, scope: !112)
!124 = !DILocation(line: 159, column: 17, scope: !112)
!125 = !DILocation(line: 159, column: 13, scope: !112)
!126 = !DILocation(line: 161, column: 13, scope: !112)
!127 = !DILocation(line: 161, column: 11, scope: !112)
!128 = !DILocation(line: 162, column: 13, scope: !112)
!129 = !DILocation(line: 162, column: 24, scope: !112)
!130 = !DILocation(line: 162, column: 22, scope: !112)
!131 = !DILocation(line: 162, column: 11, scope: !112)
!132 = !DILocation(line: 164, column: 16, scope: !112)
!133 = !DILocation(line: 165, column: 1, scope: !112)
!134 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 166, type: !135, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!135 = !DISubroutineType(types: !136)
!136 = !{!8}
!137 = !DILocation(line: 168, column: 14, scope: !134)
!138 = !DILocation(line: 168, column: 22, scope: !134)
!139 = !DILocation(line: 168, column: 20, scope: !134)
!140 = !DILocation(line: 168, column: 12, scope: !134)
!141 = !DILocation(line: 170, column: 15, scope: !134)
!142 = !DILocation(line: 170, column: 23, scope: !134)
!143 = !DILocation(line: 170, column: 21, scope: !134)
!144 = !DILocation(line: 170, column: 13, scope: !134)
!145 = !DILocation(line: 172, column: 20, scope: !134)
!146 = !DILocation(line: 172, column: 26, scope: !134)
!147 = !DILocation(line: 172, column: 25, scope: !134)
!148 = !DILocation(line: 172, column: 17, scope: !134)
!149 = !DILocation(line: 172, column: 13, scope: !134)
!150 = !DILocation(line: 174, column: 13, scope: !134)
!151 = !DILocation(line: 174, column: 11, scope: !134)
!152 = !DILocation(line: 175, column: 13, scope: !134)
!153 = !DILocation(line: 175, column: 24, scope: !134)
!154 = !DILocation(line: 175, column: 22, scope: !134)
!155 = !DILocation(line: 175, column: 11, scope: !134)
!156 = !DILocation(line: 177, column: 16, scope: !134)
!157 = !DILocation(line: 179, column: 5, scope: !134)
