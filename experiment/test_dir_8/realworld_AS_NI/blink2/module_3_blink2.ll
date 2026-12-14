; ModuleID = 'module_2_blink2.ll'
source_filename = "blink2.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@timerCount = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.1 = private unnamed_addr constant [9 x i8] c"blink2.c\00", align 1
@__PRETTY_FUNCTION__.task_main = private unnamed_addr constant [17 x i8] c"void task_main()\00", align 1
@LED_0 = dso_local global i32 0, align 4, !dbg !9
@P1OUT = dso_local global i32 0, align 4, !dbg !6
@cnt2 = dso_local global i32 0, align 4, !dbg !37
@LED_1 = dso_local global i32 0, align 4, !dbg !11
@cnt1 = dso_local global i32 0, align 4, !dbg !35
@cnt4 = dso_local global i32 0, align 4, !dbg !41
@__PRETTY_FUNCTION__.isr2 = private unnamed_addr constant [12 x i8] c"void isr2()\00", align 1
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
@__thread_func_internal_array = private constant [3 x void ()*] [void ()* @isr1, void ()* @isr2, void ()* @task_main]
@__thread_functions__ = constant void ()** getelementptr inbounds ([3 x void ()*], [3 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 3
@__thread_priorities_internal_array = private constant [3 x i32] [i32 1, i32 2, i32 0]
@__thread_priorities__ = constant i32* getelementptr inbounds ([3 x i32], [3 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_main() #0 !dbg !48 {
entry:
  call void @_sym_notify_basic_block(i64 109258160), !dbg !51
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !51
  call void @__schedule__(i32 6, i32 101, i32 2, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !51
  store i32 0, i32* @timerCount, align 4, !dbg !51
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !52
  call void @__schedule__(i32 7, i32 105, i32 2, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !52
  %1 = load i32, i32* @timerCount, align 4, !dbg !52
  %2 = icmp eq i8* null, %0, !dbg !54
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !54

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !54
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !54
  br label %entry.split.split, !dbg !54

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !54
  %cmp = icmp ne i32 %1, 0, !dbg !54
  %6 = icmp eq i8* null, %5, !dbg !55
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !55

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 109288320, i32 0, i32 2, i32 105), !dbg !55
  br label %entry.split.split.split.split, !dbg !55

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !55

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 109284832), !dbg !56
  call void @_sym_notify_call(i64 109267840), !dbg !56
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !56
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !56
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !56
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !56
  call void @__dd4av_assert_fail__(i32 106, i32 2), !dbg !56
  call void @_sym_notify_ret(i64 109267840), !dbg !56
  unreachable, !dbg !56

if.end:                                           ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 109284912), !dbg !60
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !60
  call void @__schedule__(i32 8, i32 108, i32 2, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !60
  %8 = load i32, i32* @timerCount, align 4, !dbg !60
  %9 = icmp eq i8* null, %7, !dbg !62
  br i1 %9, label %if.end.split.split, label %if.end.split, !dbg !62

if.end.split:                                     ; preds = %if.end
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !62
  %11 = call i8* @_sym_build_equal(i8* %7, i8* %10), !dbg !62
  br label %if.end.split.split, !dbg !62

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %12 = phi i8* [ null, %if.end ], [ %11, %if.end.split ], !dbg !62
  %cmp1 = icmp eq i32 %8, 0, !dbg !62
  %13 = icmp eq i8* null, %12, !dbg !63
  br i1 %13, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !63

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %cmp1, i64 109288944, i32 1, i32 2, i32 108), !dbg !63
  br label %if.end.split.split.split.split, !dbg !63

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !63

if.then2:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 109284992), !dbg !64
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !64
  call void @__schedule__(i32 9, i32 109, i32 2, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !64
  %15 = load i32, i32* @LED_0, align 4, !dbg !64
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %14, i1 true), !dbg !66
  call void @__schedule__(i32 10, i32 109, i32 2, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !66
  store i32 %15, i32* @P1OUT, align 4, !dbg !66
  br label %if.end3, !dbg !67

if.end3:                                          ; preds = %if.then2, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 109285072), !dbg !68
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !68
  call void @__schedule__(i32 11, i32 111, i32 2, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !68
  %17 = load i32, i32* @cnt2, align 4, !dbg !68
  %18 = icmp eq i8* null, %16, !dbg !68
  br i1 %18, label %if.end3.split.split, label %if.end3.split, !dbg !68

if.end3.split:                                    ; preds = %if.end3
  %19 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !68
  %20 = call i8* @_sym_build_add(i8* %16, i8* %19), !dbg !68
  br label %if.end3.split.split, !dbg !68

if.end3.split.split:                              ; preds = %if.end3.split, %if.end3
  %21 = phi i8* [ null, %if.end3 ], [ %20, %if.end3.split ], !dbg !68
  %inc = add nsw i32 %17, 1, !dbg !68
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %21, i1 true), !dbg !68
  call void @__schedule__(i32 12, i32 111, i32 2, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !68
  store i32 %inc, i32* @cnt2, align 4, !dbg !68
  call void @__schedule__(i32 -1, i32 113, i32 2, i32 3, i8* null, i32 -1), !dbg !69
  ret void, !dbg !69
}

; Function Attrs: noreturn nounwind
declare dso_local void @__assert_fail(i8*, i8*, i32, i8*) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr1() #0 !dbg !70 {
entry:
  call void @_sym_notify_basic_block(i64 109290160)
  %callId.addr.i = alloca i32, align 4
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !71
  call void @__schedule__(i32 13, i32 124, i32 0, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !71
  %1 = load i32, i32* @timerCount, align 4, !dbg !71
  %2 = icmp eq i8* null, %0, !dbg !72
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !72

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !72
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !72
  br label %entry.split.split, !dbg !72

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !72
  %add = add i32 %1, 1, !dbg !72
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* %5, i1 true), !dbg !73
  call void @__schedule__(i32 14, i32 124, i32 0, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !73
  store i32 %add, i32* @timerCount, align 4, !dbg !73
  %6 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !74
  call void @__schedule__(i32 15, i32 128, i32 0, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !74
  %7 = load i32, i32* @timerCount, align 4, !dbg !74
  %8 = icmp eq i8* null, %6, !dbg !76
  br i1 %8, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !76

entry.split.split.split:                          ; preds = %entry.split.split
  %9 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !76
  %10 = call i8* @_sym_build_not_equal(i8* %6, i8* %9), !dbg !76
  br label %entry.split.split.split.split, !dbg !76

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %11 = phi i8* [ null, %entry.split.split ], [ %10, %entry.split.split.split ], !dbg !76
  %cmp = icmp ne i32 %7, 0, !dbg !76
  %12 = icmp eq i8* null, %11, !dbg !77
  br i1 %12, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !77

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %11, i1 %cmp, i64 109293040, i32 2, i32 0, i32 128), !dbg !77
  br label %entry.split.split.split.split.split.split, !dbg !77

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !77

if.then:                                          ; preds = %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 109291280), !dbg !78
  br label %if.end, !dbg !78

if.end:                                           ; preds = %if.then, %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 109291360), !dbg !80
  %13 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !80
  call void @__schedule__(i32 16, i32 131, i32 0, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !80
  %14 = load i32, i32* @timerCount, align 4, !dbg !80
  %15 = icmp eq i8* null, %13, !dbg !82
  br i1 %15, label %if.end.split.split, label %if.end.split, !dbg !82

if.end.split:                                     ; preds = %if.end
  %16 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !82
  %17 = call i8* @_sym_build_equal(i8* %13, i8* %16), !dbg !82
  br label %if.end.split.split, !dbg !82

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %18 = phi i8* [ null, %if.end ], [ %17, %if.end.split ], !dbg !82
  %cmp1 = icmp eq i32 %14, 0, !dbg !82
  %19 = icmp eq i8* null, %18, !dbg !83
  br i1 %19, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !83

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %18, i1 %cmp1, i64 109293776, i32 3, i32 0, i32 131), !dbg !83
  br label %if.end.split.split.split.split, !dbg !83

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp1, label %if.then2, label %if.end4, !dbg !83

if.then2:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 109291440), !dbg !84
  %20 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !84
  call void @__schedule__(i32 17, i32 132, i32 0, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !84
  %21 = load i32, i32* @LED_0, align 4, !dbg !84
  %22 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !86
  call void @__schedule__(i32 18, i32 132, i32 0, i32 0, i8* bitcast (i32* @LED_1 to i8*), i32 4), !dbg !86
  %23 = load i32, i32* @LED_1, align 4, !dbg !86
  %24 = icmp eq i8* null, %20, !dbg !87
  %25 = icmp eq i8* null, %22, !dbg !87
  %26 = and i1 %24, %25, !dbg !87
  br i1 %26, label %if.then2.split.split, label %if.then2.split, !dbg !87

if.then2.split:                                   ; preds = %if.then2
  br i1 %24, label %27, label %30, !dbg !87

27:                                               ; preds = %if.then2.split
  %28 = zext i32 %21 to i64, !dbg !87
  %29 = call i8* @_sym_build_integer(i64 %28, i8 32), !dbg !87
  br label %30, !dbg !87

30:                                               ; preds = %27, %if.then2.split
  %31 = phi i8* [ %20, %if.then2.split ], [ %29, %27 ], !dbg !87
  br i1 %25, label %32, label %35, !dbg !87

32:                                               ; preds = %30
  %33 = zext i32 %23 to i64, !dbg !87
  %34 = call i8* @_sym_build_integer(i64 %33, i8 32), !dbg !87
  br label %35, !dbg !87

35:                                               ; preds = %32, %30
  %36 = phi i8* [ %22, %30 ], [ %34, %32 ], !dbg !87
  %37 = call i8* @_sym_build_add(i8* %31, i8* %36), !dbg !87
  br label %if.then2.split.split, !dbg !87

if.then2.split.split:                             ; preds = %35, %if.then2
  %38 = phi i8* [ null, %if.then2 ], [ %37, %35 ], !dbg !87
  %add3 = add nsw i32 %21, %23, !dbg !87
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %38, i1 true), !dbg !88
  call void @__schedule__(i32 19, i32 132, i32 0, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !88
  store i32 %add3, i32* @P1OUT, align 4, !dbg !88
  br label %if.end4, !dbg !89

if.end4:                                          ; preds = %if.then2.split.split, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 109291520), !dbg !90
  %39 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !90
  call void @__schedule__(i32 20, i32 134, i32 0, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !90
  %40 = load i32, i32* @cnt1, align 4, !dbg !90
  %41 = icmp eq i8* null, %39, !dbg !90
  br i1 %41, label %if.end4.split.split, label %if.end4.split, !dbg !90

if.end4.split:                                    ; preds = %if.end4
  %42 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !90
  %43 = call i8* @_sym_build_add(i8* %39, i8* %42), !dbg !90
  br label %if.end4.split.split, !dbg !90

if.end4.split.split:                              ; preds = %if.end4.split, %if.end4
  %44 = phi i8* [ null, %if.end4 ], [ %43, %if.end4.split ], !dbg !90
  %inc = add nsw i32 %40, 1, !dbg !90
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %44, i1 true), !dbg !90
  call void @__schedule__(i32 21, i32 134, i32 0, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !90
  store i32 %inc, i32* @cnt1, align 4, !dbg !90
  %45 = bitcast i32* %callId.addr.i to i8*
  %46 = ptrtoint i32* %callId.addr.i to i64
  call void @_sym_write_memory(i64 %46, i64 4, i8* null, i1 true)
  store i32 1, i32* %callId.addr.i, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !91
  call void @__schedule__(i32 22, i32 146, i32 0, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !91
  store i32 1, i32* @timerCount, align 4, !dbg !91
  %47 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !96
  call void @__schedule__(i32 23, i32 147, i32 0, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !96
  %48 = load i32, i32* @cnt4, align 4, !dbg !96
  %49 = icmp eq i8* null, %47, !dbg !96
  br i1 %49, label %if.end4.split.split.split.split, label %if.end4.split.split.split, !dbg !96

if.end4.split.split.split:                        ; preds = %if.end4.split.split
  %50 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !96
  %51 = call i8* @_sym_build_add(i8* %47, i8* %50), !dbg !96
  br label %if.end4.split.split.split.split, !dbg !96

if.end4.split.split.split.split:                  ; preds = %if.end4.split.split.split, %if.end4.split.split
  %52 = phi i8* [ null, %if.end4.split.split ], [ %51, %if.end4.split.split.split ], !dbg !96
  %inc.i = add nsw i32 %48, 1, !dbg !96
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %52, i1 true), !dbg !96
  call void @__schedule__(i32 24, i32 147, i32 0, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !96
  store i32 %inc.i, i32* @cnt4, align 4, !dbg !96
  %53 = bitcast i32* %callId.addr.i to i8*, !dbg !97
  call void @__schedule__(i32 -1, i32 137, i32 0, i32 3, i8* null, i32 -1), !dbg !98
  ret void, !dbg !98
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @Timer_Force_isr(i32 %callId) #0 !dbg !92 {
entry:
  %callId.addr = alloca i32, align 4
  store i32 %callId, i32* %callId.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %callId.addr, metadata !99, metadata !DIExpression()), !dbg !100
  store i32 1, i32* @timerCount, align 4, !dbg !101
  %0 = load i32, i32* @cnt4, align 4, !dbg !102
  %inc = add nsw i32 %0, 1, !dbg !102
  store i32 %inc, i32* @cnt4, align 4, !dbg !102
  ret void, !dbg !103
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr2() #0 !dbg !104 {
entry:
  call void @_sym_notify_basic_block(i64 109300816), !dbg !105
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !105
  call void @__schedule__(i32 25, i32 156, i32 1, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !105
  store i32 0, i32* @timerCount, align 4, !dbg !105
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !106
  call void @__schedule__(i32 26, i32 160, i32 1, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !106
  %1 = load i32, i32* @timerCount, align 4, !dbg !106
  %2 = icmp eq i8* null, %0, !dbg !108
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !108

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !108
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !108
  br label %entry.split.split, !dbg !108

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !108
  %cmp = icmp ne i32 %1, 0, !dbg !108
  %6 = icmp eq i8* null, %5, !dbg !109
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !109

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 109303024, i32 4, i32 1, i32 160), !dbg !109
  br label %entry.split.split.split.split, !dbg !109

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !109

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 109301280), !dbg !110
  call void @_sym_notify_call(i64 109303312), !dbg !110
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !110
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !110
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !110
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !110
  call void @__dd4av_assert_fail__(i32 161, i32 1), !dbg !110
  call void @_sym_notify_ret(i64 109303312), !dbg !110
  unreachable, !dbg !110

if.end:                                           ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 109301360), !dbg !114
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !114
  call void @__schedule__(i32 27, i32 163, i32 1, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !114
  %8 = load i32, i32* @timerCount, align 4, !dbg !114
  %9 = icmp eq i8* null, %7, !dbg !116
  br i1 %9, label %if.end.split.split, label %if.end.split, !dbg !116

if.end.split:                                     ; preds = %if.end
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !116
  %11 = call i8* @_sym_build_equal(i8* %7, i8* %10), !dbg !116
  br label %if.end.split.split, !dbg !116

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %12 = phi i8* [ null, %if.end ], [ %11, %if.end.split ], !dbg !116
  %cmp1 = icmp eq i32 %8, 0, !dbg !116
  %13 = icmp eq i8* null, %12, !dbg !117
  br i1 %13, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !117

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %cmp1, i64 109303904, i32 5, i32 1, i32 163), !dbg !117
  br label %if.end.split.split.split.split, !dbg !117

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !117

if.then2:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 109301440), !dbg !118
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !118
  call void @__schedule__(i32 28, i32 164, i32 1, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !118
  %15 = load i32, i32* @LED_0, align 4, !dbg !118
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %14, i1 true), !dbg !120
  call void @__schedule__(i32 29, i32 164, i32 1, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !120
  store i32 %15, i32* @P1OUT, align 4, !dbg !120
  br label %if.end3, !dbg !121

if.end3:                                          ; preds = %if.then2, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 109301520), !dbg !122
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !122
  call void @__schedule__(i32 30, i32 166, i32 1, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !122
  %17 = load i32, i32* @cnt3, align 4, !dbg !122
  %18 = icmp eq i8* null, %16, !dbg !122
  br i1 %18, label %if.end3.split.split, label %if.end3.split, !dbg !122

if.end3.split:                                    ; preds = %if.end3
  %19 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !122
  %20 = call i8* @_sym_build_add(i8* %16, i8* %19), !dbg !122
  br label %if.end3.split.split, !dbg !122

if.end3.split.split:                              ; preds = %if.end3.split, %if.end3
  %21 = phi i8* [ null, %if.end3 ], [ %20, %if.end3.split ], !dbg !122
  %inc = add nsw i32 %17, 1, !dbg !122
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %21, i1 true), !dbg !122
  call void @__schedule__(i32 31, i32 166, i32 1, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !122
  store i32 %inc, i32* @cnt3, align 4, !dbg !122
  call void @__schedule__(i32 -1, i32 168, i32 1, i32 3, i8* null, i32 -1), !dbg !123
  ret void, !dbg !123
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr3() #0 !dbg !124 {
entry:
  ret void, !dbg !125
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr4() #0 !dbg !126 {
entry:
  ret void, !dbg !127
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !128 {
entry:
  call void @_sym_notify_basic_block(i64 109306528), !dbg !129
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @WDTPW to i64), i64 4, i1 true), !dbg !129
  %1 = load i32, i32* @WDTPW, align 4, !dbg !129
  %2 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @WDTHOLD to i64), i64 4, i1 true), !dbg !130
  %3 = load i32, i32* @WDTHOLD, align 4, !dbg !130
  %4 = icmp eq i8* null, %0, !dbg !131
  %5 = icmp eq i8* null, %2, !dbg !131
  %6 = and i1 %4, %5, !dbg !131
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !131

entry.split:                                      ; preds = %entry
  br i1 %4, label %7, label %10, !dbg !131

7:                                                ; preds = %entry.split
  %8 = zext i32 %1 to i64, !dbg !131
  %9 = call i8* @_sym_build_integer(i64 %8, i8 32), !dbg !131
  br label %10, !dbg !131

10:                                               ; preds = %7, %entry.split
  %11 = phi i8* [ %0, %entry.split ], [ %9, %7 ], !dbg !131
  br i1 %5, label %12, label %15, !dbg !131

12:                                               ; preds = %10
  %13 = zext i32 %3 to i64, !dbg !131
  %14 = call i8* @_sym_build_integer(i64 %13, i8 32), !dbg !131
  br label %15, !dbg !131

15:                                               ; preds = %12, %10
  %16 = phi i8* [ %2, %10 ], [ %14, %12 ], !dbg !131
  %17 = call i8* @_sym_build_add(i8* %11, i8* %16), !dbg !131
  br label %entry.split.split, !dbg !131

entry.split.split:                                ; preds = %15, %entry
  %18 = phi i8* [ null, %entry ], [ %17, %15 ], !dbg !131
  %add = add nsw i32 %1, %3, !dbg !131
  call void @_sym_write_memory(i64 ptrtoint (i32* @WDTCTL to i64), i64 4, i8* %18, i1 true), !dbg !132
  store i32 %add, i32* @WDTCTL, align 4, !dbg !132
  %19 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !133
  %20 = load i32, i32* @LED_0, align 4, !dbg !133
  %21 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !134
  %22 = load i32, i32* @LED_1, align 4, !dbg !134
  %23 = icmp eq i8* null, %19, !dbg !135
  %24 = icmp eq i8* null, %21, !dbg !135
  %25 = and i1 %23, %24, !dbg !135
  br i1 %25, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !135

entry.split.split.split:                          ; preds = %entry.split.split
  br i1 %23, label %26, label %29, !dbg !135

26:                                               ; preds = %entry.split.split.split
  %27 = zext i32 %20 to i64, !dbg !135
  %28 = call i8* @_sym_build_integer(i64 %27, i8 32), !dbg !135
  br label %29, !dbg !135

29:                                               ; preds = %26, %entry.split.split.split
  %30 = phi i8* [ %19, %entry.split.split.split ], [ %28, %26 ], !dbg !135
  br i1 %24, label %31, label %34, !dbg !135

31:                                               ; preds = %29
  %32 = zext i32 %22 to i64, !dbg !135
  %33 = call i8* @_sym_build_integer(i64 %32, i8 32), !dbg !135
  br label %34, !dbg !135

34:                                               ; preds = %31, %29
  %35 = phi i8* [ %21, %29 ], [ %33, %31 ], !dbg !135
  %36 = call i8* @_sym_build_add(i8* %30, i8* %35), !dbg !135
  br label %entry.split.split.split.split, !dbg !135

entry.split.split.split.split:                    ; preds = %34, %entry.split.split
  %37 = phi i8* [ null, %entry.split.split ], [ %36, %34 ], !dbg !135
  %add1 = add nsw i32 %20, %22, !dbg !135
  call void @_sym_write_memory(i64 ptrtoint (i32* @LED_DIR to i64), i64 4, i8* %37, i1 true), !dbg !136
  store i32 %add1, i32* @LED_DIR, align 4, !dbg !136
  %38 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !137
  %39 = load i32, i32* @LED_0, align 4, !dbg !137
  %40 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !138
  %41 = load i32, i32* @LED_1, align 4, !dbg !138
  %42 = icmp eq i8* null, %38, !dbg !139
  %43 = icmp eq i8* null, %40, !dbg !139
  %44 = and i1 %42, %43, !dbg !139
  br i1 %44, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !139

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  br i1 %42, label %45, label %48, !dbg !139

45:                                               ; preds = %entry.split.split.split.split.split
  %46 = zext i32 %39 to i64, !dbg !139
  %47 = call i8* @_sym_build_integer(i64 %46, i8 32), !dbg !139
  br label %48, !dbg !139

48:                                               ; preds = %45, %entry.split.split.split.split.split
  %49 = phi i8* [ %38, %entry.split.split.split.split.split ], [ %47, %45 ], !dbg !139
  br i1 %43, label %50, label %53, !dbg !139

50:                                               ; preds = %48
  %51 = zext i32 %41 to i64, !dbg !139
  %52 = call i8* @_sym_build_integer(i64 %51, i8 32), !dbg !139
  br label %53, !dbg !139

53:                                               ; preds = %50, %48
  %54 = phi i8* [ %40, %48 ], [ %52, %50 ], !dbg !139
  %55 = call i8* @_sym_build_add(i8* %49, i8* %54), !dbg !139
  br label %entry.split.split.split.split.split.split, !dbg !139

entry.split.split.split.split.split.split:        ; preds = %53, %entry.split.split.split.split
  %56 = phi i8* [ null, %entry.split.split.split.split ], [ %55, %53 ], !dbg !139
  %add2 = add nsw i32 %39, %41, !dbg !139
  %57 = icmp eq i8* null, %56, !dbg !140
  %58 = and i1 true, %57, !dbg !140
  br i1 %58, label %entry.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split, !dbg !140

entry.split.split.split.split.split.split.split:  ; preds = %entry.split.split.split.split.split.split
  %59 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !140
  %60 = call i8* @_sym_build_add(i8* %59, i8* %56), !dbg !140
  br label %entry.split.split.split.split.split.split.split.split, !dbg !140

entry.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split
  %61 = phi i8* [ null, %entry.split.split.split.split.split.split ], [ %60, %entry.split.split.split.split.split.split.split ], !dbg !140
  %add3 = add nsw i32 1, %add2, !dbg !140
  call void @_sym_write_memory(i64 ptrtoint (i32* @LED_OUT to i64), i64 4, i8* %61, i1 true), !dbg !141
  store i32 %add3, i32* @LED_OUT, align 4, !dbg !141
  %62 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @CCIE to i64), i64 4, i1 true), !dbg !142
  %63 = load i32, i32* @CCIE, align 4, !dbg !142
  call void @_sym_write_memory(i64 ptrtoint (i32* @CCTL0 to i64), i64 4, i8* %62, i1 true), !dbg !143
  store i32 %63, i32* @CCTL0, align 4, !dbg !143
  %64 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @TASSEL_2 to i64), i64 4, i1 true), !dbg !144
  %65 = load i32, i32* @TASSEL_2, align 4, !dbg !144
  %66 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @MC_2 to i64), i64 4, i1 true), !dbg !145
  %67 = load i32, i32* @MC_2, align 4, !dbg !145
  %68 = icmp eq i8* null, %64, !dbg !146
  %69 = icmp eq i8* null, %66, !dbg !146
  %70 = and i1 %68, %69, !dbg !146
  br i1 %70, label %entry.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split, !dbg !146

entry.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split
  br i1 %68, label %71, label %74, !dbg !146

71:                                               ; preds = %entry.split.split.split.split.split.split.split.split.split
  %72 = zext i32 %65 to i64, !dbg !146
  %73 = call i8* @_sym_build_integer(i64 %72, i8 32), !dbg !146
  br label %74, !dbg !146

74:                                               ; preds = %71, %entry.split.split.split.split.split.split.split.split.split
  %75 = phi i8* [ %64, %entry.split.split.split.split.split.split.split.split.split ], [ %73, %71 ], !dbg !146
  br i1 %69, label %76, label %79, !dbg !146

76:                                               ; preds = %74
  %77 = zext i32 %67 to i64, !dbg !146
  %78 = call i8* @_sym_build_integer(i64 %77, i8 32), !dbg !146
  br label %79, !dbg !146

79:                                               ; preds = %76, %74
  %80 = phi i8* [ %66, %74 ], [ %78, %76 ], !dbg !146
  %81 = call i8* @_sym_build_add(i8* %75, i8* %80), !dbg !146
  br label %entry.split.split.split.split.split.split.split.split.split.split, !dbg !146

entry.split.split.split.split.split.split.split.split.split.split: ; preds = %79, %entry.split.split.split.split.split.split.split.split
  %82 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split ], [ %81, %79 ], !dbg !146
  %add4 = add nsw i32 %65, %67, !dbg !146
  call void @_sym_write_memory(i64 ptrtoint (i32* @TACTL to i64), i64 4, i8* %82, i1 true), !dbg !147
  store i32 %add4, i32* @TACTL, align 4, !dbg !147
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !148
  store i32 0, i32* @timerCount, align 4, !dbg !148
  ret void, !dbg !149
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !150 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  %0 = load i32, i32* @WDTPW, align 4, !dbg !153
  %1 = load i32, i32* @WDTHOLD, align 4, !dbg !154
  %add = add nsw i32 %0, %1, !dbg !155
  store i32 %add, i32* @WDTCTL, align 4, !dbg !156
  %2 = load i32, i32* @LED_0, align 4, !dbg !157
  %3 = load i32, i32* @LED_1, align 4, !dbg !158
  %add1 = add nsw i32 %2, %3, !dbg !159
  store i32 %add1, i32* @LED_DIR, align 4, !dbg !160
  %4 = load i32, i32* @LED_0, align 4, !dbg !161
  %5 = load i32, i32* @LED_1, align 4, !dbg !162
  %add2 = add nsw i32 %4, %5, !dbg !163
  %add3 = add nsw i32 1, %add2, !dbg !164
  store i32 %add3, i32* @LED_OUT, align 4, !dbg !165
  %6 = load i32, i32* @CCIE, align 4, !dbg !166
  store i32 %6, i32* @CCTL0, align 4, !dbg !167
  %7 = load i32, i32* @TASSEL_2, align 4, !dbg !168
  %8 = load i32, i32* @MC_2, align 4, !dbg !169
  %add4 = add nsw i32 %7, %8, !dbg !170
  store i32 %add4, i32* @TACTL, align 4, !dbg !171
  store i32 0, i32* @timerCount, align 4, !dbg !172
  ret i32 0, !dbg !173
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
  store i32 0, i32* @timerCount, align 4
  store i32 0, i32* @LED_0, align 4
  store i32 0, i32* @P1OUT, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @LED_1, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cnt4, align 4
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
attributes #2 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #3 = { argmemonly nofree nosync nounwind willreturn }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!44, !45, !46}
!llvm.ident = !{!47}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "timerCount", scope: !2, file: !3, line: 70, type: !43, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "blink2.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AS_NI/blink2")
!4 = !{}
!5 = !{!0, !6, !9, !11, !13, !15, !17, !19, !21, !23, !25, !27, !29, !31, !33, !35, !37, !39, !41}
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
!43 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!44 = !{i32 7, !"Dwarf Version", i32 4}
!45 = !{i32 2, !"Debug Info Version", i32 3}
!46 = !{i32 1, !"wchar_size", i32 4}
!47 = !{!"clang version 12.0.1"}
!48 = distinct !DISubprogram(name: "task_main", scope: !3, file: !3, line: 96, type: !49, scopeLine: 97, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!49 = !DISubroutineType(types: !50)
!50 = !{null}
!51 = !DILocation(line: 101, column: 20, scope: !48)
!52 = !DILocation(line: 105, column: 13, scope: !53)
!53 = distinct !DILexicalBlock(scope: !48, file: !3, line: 105, column: 13)
!54 = !DILocation(line: 105, column: 24, scope: !53)
!55 = !DILocation(line: 105, column: 13, scope: !48)
!56 = !DILocation(line: 106, column: 13, scope: !57)
!57 = distinct !DILexicalBlock(scope: !58, file: !3, line: 106, column: 13)
!58 = distinct !DILexicalBlock(scope: !59, file: !3, line: 106, column: 13)
!59 = distinct !DILexicalBlock(scope: !53, file: !3, line: 105, column: 30)
!60 = !DILocation(line: 108, column: 13, scope: !61)
!61 = distinct !DILexicalBlock(scope: !48, file: !3, line: 108, column: 13)
!62 = !DILocation(line: 108, column: 24, scope: !61)
!63 = !DILocation(line: 108, column: 13, scope: !48)
!64 = !DILocation(line: 109, column: 22, scope: !65)
!65 = distinct !DILexicalBlock(scope: !61, file: !3, line: 108, column: 30)
!66 = !DILocation(line: 109, column: 20, scope: !65)
!67 = !DILocation(line: 110, column: 9, scope: !65)
!68 = !DILocation(line: 111, column: 13, scope: !48)
!69 = !DILocation(line: 113, column: 1, scope: !48)
!70 = distinct !DISubprogram(name: "isr1", scope: !3, file: !3, line: 118, type: !49, scopeLine: 119, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!71 = !DILocation(line: 124, column: 23, scope: !70)
!72 = !DILocation(line: 124, column: 34, scope: !70)
!73 = !DILocation(line: 124, column: 20, scope: !70)
!74 = !DILocation(line: 128, column: 13, scope: !75)
!75 = distinct !DILexicalBlock(scope: !70, file: !3, line: 128, column: 13)
!76 = !DILocation(line: 128, column: 24, scope: !75)
!77 = !DILocation(line: 128, column: 13, scope: !70)
!78 = !DILocation(line: 130, column: 9, scope: !79)
!79 = distinct !DILexicalBlock(scope: !75, file: !3, line: 128, column: 30)
!80 = !DILocation(line: 131, column: 12, scope: !81)
!81 = distinct !DILexicalBlock(scope: !70, file: !3, line: 131, column: 12)
!82 = !DILocation(line: 131, column: 23, scope: !81)
!83 = !DILocation(line: 131, column: 12, scope: !70)
!84 = !DILocation(line: 132, column: 22, scope: !85)
!85 = distinct !DILexicalBlock(scope: !81, file: !3, line: 131, column: 29)
!86 = !DILocation(line: 132, column: 30, scope: !85)
!87 = !DILocation(line: 132, column: 28, scope: !85)
!88 = !DILocation(line: 132, column: 19, scope: !85)
!89 = !DILocation(line: 133, column: 9, scope: !85)
!90 = !DILocation(line: 134, column: 13, scope: !70)
!91 = !DILocation(line: 146, column: 20, scope: !92, inlinedAt: !95)
!92 = distinct !DISubprogram(name: "Timer_Force_isr", scope: !3, file: !3, line: 140, type: !93, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!93 = !DISubroutineType(types: !94)
!94 = !{null, !8}
!95 = distinct !DILocation(line: 136, column: 5, scope: !70)
!96 = !DILocation(line: 147, column: 13, scope: !92, inlinedAt: !95)
!97 = !DILocation(line: 149, column: 1, scope: !92, inlinedAt: !95)
!98 = !DILocation(line: 137, column: 1, scope: !70)
!99 = !DILocalVariable(name: "callId", arg: 1, scope: !92, file: !3, line: 140, type: !8)
!100 = !DILocation(line: 140, column: 26, scope: !92)
!101 = !DILocation(line: 146, column: 20, scope: !92)
!102 = !DILocation(line: 147, column: 13, scope: !92)
!103 = !DILocation(line: 149, column: 1, scope: !92)
!104 = distinct !DISubprogram(name: "isr2", scope: !3, file: !3, line: 153, type: !49, scopeLine: 154, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!105 = !DILocation(line: 156, column: 20, scope: !104)
!106 = !DILocation(line: 160, column: 13, scope: !107)
!107 = distinct !DILexicalBlock(scope: !104, file: !3, line: 160, column: 13)
!108 = !DILocation(line: 160, column: 24, scope: !107)
!109 = !DILocation(line: 160, column: 13, scope: !104)
!110 = !DILocation(line: 161, column: 13, scope: !111)
!111 = distinct !DILexicalBlock(scope: !112, file: !3, line: 161, column: 13)
!112 = distinct !DILexicalBlock(scope: !113, file: !3, line: 161, column: 13)
!113 = distinct !DILexicalBlock(scope: !107, file: !3, line: 160, column: 30)
!114 = !DILocation(line: 163, column: 13, scope: !115)
!115 = distinct !DILexicalBlock(scope: !104, file: !3, line: 163, column: 13)
!116 = !DILocation(line: 163, column: 24, scope: !115)
!117 = !DILocation(line: 163, column: 13, scope: !104)
!118 = !DILocation(line: 164, column: 22, scope: !119)
!119 = distinct !DILexicalBlock(scope: !115, file: !3, line: 163, column: 30)
!120 = !DILocation(line: 164, column: 20, scope: !119)
!121 = !DILocation(line: 165, column: 9, scope: !119)
!122 = !DILocation(line: 166, column: 13, scope: !104)
!123 = !DILocation(line: 168, column: 1, scope: !104)
!124 = distinct !DISubprogram(name: "isr3", scope: !3, file: !3, line: 172, type: !49, scopeLine: 172, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!125 = !DILocation(line: 172, column: 13, scope: !124)
!126 = distinct !DISubprogram(name: "isr4", scope: !3, file: !3, line: 174, type: !49, scopeLine: 174, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!127 = !DILocation(line: 174, column: 13, scope: !126)
!128 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 175, type: !49, scopeLine: 175, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!129 = !DILocation(line: 176, column: 14, scope: !128)
!130 = !DILocation(line: 176, column: 22, scope: !128)
!131 = !DILocation(line: 176, column: 20, scope: !128)
!132 = !DILocation(line: 176, column: 12, scope: !128)
!133 = !DILocation(line: 178, column: 15, scope: !128)
!134 = !DILocation(line: 178, column: 23, scope: !128)
!135 = !DILocation(line: 178, column: 21, scope: !128)
!136 = !DILocation(line: 178, column: 13, scope: !128)
!137 = !DILocation(line: 180, column: 20, scope: !128)
!138 = !DILocation(line: 180, column: 26, scope: !128)
!139 = !DILocation(line: 180, column: 25, scope: !128)
!140 = !DILocation(line: 180, column: 17, scope: !128)
!141 = !DILocation(line: 180, column: 13, scope: !128)
!142 = !DILocation(line: 182, column: 13, scope: !128)
!143 = !DILocation(line: 182, column: 11, scope: !128)
!144 = !DILocation(line: 183, column: 13, scope: !128)
!145 = !DILocation(line: 183, column: 24, scope: !128)
!146 = !DILocation(line: 183, column: 22, scope: !128)
!147 = !DILocation(line: 183, column: 11, scope: !128)
!148 = !DILocation(line: 185, column: 16, scope: !128)
!149 = !DILocation(line: 186, column: 1, scope: !128)
!150 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 187, type: !151, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!151 = !DISubroutineType(types: !152)
!152 = !{!8}
!153 = !DILocation(line: 189, column: 14, scope: !150)
!154 = !DILocation(line: 189, column: 22, scope: !150)
!155 = !DILocation(line: 189, column: 20, scope: !150)
!156 = !DILocation(line: 189, column: 12, scope: !150)
!157 = !DILocation(line: 191, column: 15, scope: !150)
!158 = !DILocation(line: 191, column: 23, scope: !150)
!159 = !DILocation(line: 191, column: 21, scope: !150)
!160 = !DILocation(line: 191, column: 13, scope: !150)
!161 = !DILocation(line: 193, column: 20, scope: !150)
!162 = !DILocation(line: 193, column: 26, scope: !150)
!163 = !DILocation(line: 193, column: 25, scope: !150)
!164 = !DILocation(line: 193, column: 17, scope: !150)
!165 = !DILocation(line: 193, column: 13, scope: !150)
!166 = !DILocation(line: 195, column: 13, scope: !150)
!167 = !DILocation(line: 195, column: 11, scope: !150)
!168 = !DILocation(line: 196, column: 13, scope: !150)
!169 = !DILocation(line: 196, column: 24, scope: !150)
!170 = !DILocation(line: 196, column: 22, scope: !150)
!171 = !DILocation(line: 196, column: 11, scope: !150)
!172 = !DILocation(line: 198, column: 16, scope: !150)
!173 = !DILocation(line: 202, column: 5, scope: !150)
