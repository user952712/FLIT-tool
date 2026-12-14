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
@cnt4 = dso_local global i32 0, align 4, !dbg !41
@cnt3 = dso_local global i32 0, align 4, !dbg !39
@.str = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.1 = private unnamed_addr constant [9 x i8] c"blink3.c\00", align 1
@__PRETTY_FUNCTION__.isr3 = private unnamed_addr constant [12 x i8] c"void isr3()\00", align 1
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
@__thread_func_internal_array = private constant [4 x void ()*] [void ()* @isr1, void ()* @isr2, void ()* @isr3, void ()* @task_main]
@__thread_functions__ = constant void ()** getelementptr inbounds ([4 x void ()*], [4 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 4
@__thread_priorities_internal_array = private constant [4 x i32] [i32 1, i32 2, i32 3, i32 0]
@__thread_priorities__ = constant i32* getelementptr inbounds ([4 x i32], [4 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_main() #0 !dbg !50 {
entry:
  call void @_sym_notify_basic_block(i64 106650912)
  %callId.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !53
  call void @__schedule__(i32 7, i32 105, i32 3, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !53
  store i32 1, i32* @timerCount, align 4, !dbg !53
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !54
  call void @__schedule__(i32 8, i32 109, i32 3, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !54
  %1 = load i32, i32* @timerCount, align 4, !dbg !54
  %2 = icmp eq i8* null, %0, !dbg !56
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !56

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !56
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !56
  br label %entry.split.split, !dbg !56

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !56
  %cmp = icmp ne i32 %1, 0, !dbg !56
  %6 = icmp eq i8* null, %5, !dbg !57
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !57

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 106680320, i32 0, i32 3, i32 109), !dbg !57
  br label %entry.split.split.split.split, !dbg !57

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !57

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 106679456), !dbg !58
  br label %if.end, !dbg !58

if.end:                                           ; preds = %if.then, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 106679536), !dbg !60
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !60
  call void @__schedule__(i32 9, i32 112, i32 3, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !60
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
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %cmp1, i64 106680960, i32 1, i32 3, i32 112), !dbg !63
  br label %if.end.split.split.split.split, !dbg !63

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !63

if.then2:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 106679616), !dbg !64
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !64
  call void @__schedule__(i32 10, i32 113, i32 3, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !64
  %15 = load i32, i32* @LED_0, align 4, !dbg !64
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !66
  call void @__schedule__(i32 11, i32 113, i32 3, i32 0, i8* bitcast (i32* @LED_1 to i8*), i32 4), !dbg !66
  %17 = load i32, i32* @LED_1, align 4, !dbg !66
  %18 = icmp eq i8* null, %14, !dbg !67
  %19 = icmp eq i8* null, %16, !dbg !67
  %20 = and i1 %18, %19, !dbg !67
  br i1 %20, label %if.then2.split.split, label %if.then2.split, !dbg !67

if.then2.split:                                   ; preds = %if.then2
  br i1 %18, label %21, label %24, !dbg !67

21:                                               ; preds = %if.then2.split
  %22 = zext i32 %15 to i64, !dbg !67
  %23 = call i8* @_sym_build_integer(i64 %22, i8 32), !dbg !67
  br label %24, !dbg !67

24:                                               ; preds = %21, %if.then2.split
  %25 = phi i8* [ %14, %if.then2.split ], [ %23, %21 ], !dbg !67
  br i1 %19, label %26, label %29, !dbg !67

26:                                               ; preds = %24
  %27 = zext i32 %17 to i64, !dbg !67
  %28 = call i8* @_sym_build_integer(i64 %27, i8 32), !dbg !67
  br label %29, !dbg !67

29:                                               ; preds = %26, %24
  %30 = phi i8* [ %16, %24 ], [ %28, %26 ], !dbg !67
  %31 = call i8* @_sym_build_add(i8* %25, i8* %30), !dbg !67
  br label %if.then2.split.split, !dbg !67

if.then2.split.split:                             ; preds = %29, %if.then2
  %32 = phi i8* [ null, %if.then2 ], [ %31, %29 ], !dbg !67
  %add = add nsw i32 %15, %17, !dbg !67
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %32, i1 true), !dbg !68
  call void @__schedule__(i32 12, i32 113, i32 3, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !68
  store i32 %add, i32* @P1OUT, align 4, !dbg !68
  br label %if.end3, !dbg !69

if.end3:                                          ; preds = %if.then2.split.split, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 106679696), !dbg !70
  %33 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !70
  call void @__schedule__(i32 13, i32 115, i32 3, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !70
  %34 = load i32, i32* @cnt1, align 4, !dbg !70
  %35 = icmp eq i8* null, %33, !dbg !70
  br i1 %35, label %if.end3.split.split, label %if.end3.split, !dbg !70

if.end3.split:                                    ; preds = %if.end3
  %36 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !70
  %37 = call i8* @_sym_build_add(i8* %33, i8* %36), !dbg !70
  br label %if.end3.split.split, !dbg !70

if.end3.split.split:                              ; preds = %if.end3.split, %if.end3
  %38 = phi i8* [ null, %if.end3 ], [ %37, %if.end3.split ], !dbg !70
  %inc = add nsw i32 %34, 1, !dbg !70
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %38, i1 true), !dbg !70
  call void @__schedule__(i32 14, i32 115, i32 3, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !70
  store i32 %inc, i32* @cnt1, align 4, !dbg !70
  %39 = bitcast i32* %callId.addr.i to i8*
  %40 = ptrtoint i32* %callId.addr.i to i64
  call void @_sym_write_memory(i64 %40, i64 4, i8* null, i1 true)
  store i32 0, i32* %callId.addr.i, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !71
  call void @__schedule__(i32 15, i32 126, i32 3, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !71
  store i32 1, i32* @timerCount, align 4, !dbg !71
  %41 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !76
  call void @__schedule__(i32 16, i32 130, i32 3, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !76
  %42 = load i32, i32* @timerCount, align 4, !dbg !76
  %43 = icmp eq i8* null, %41, !dbg !78
  br i1 %43, label %if.end3.split.split.split.split, label %if.end3.split.split.split, !dbg !78

if.end3.split.split.split:                        ; preds = %if.end3.split.split
  %44 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !78
  %45 = call i8* @_sym_build_not_equal(i8* %41, i8* %44), !dbg !78
  br label %if.end3.split.split.split.split, !dbg !78

if.end3.split.split.split.split:                  ; preds = %if.end3.split.split.split, %if.end3.split.split
  %46 = phi i8* [ null, %if.end3.split.split ], [ %45, %if.end3.split.split.split ], !dbg !78
  %cmp.i = icmp ne i32 %42, 0, !dbg !78
  %47 = icmp eq i8* null, %46, !dbg !79
  br i1 %47, label %if.end3.split.split.split.split.split.split, label %if.end3.split.split.split.split.split, !dbg !79

if.end3.split.split.split.split.split:            ; preds = %if.end3.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %46, i1 %cmp.i, i64 106801392, i32 2, i32 3, i32 130), !dbg !79
  br label %if.end3.split.split.split.split.split.split, !dbg !79

if.end3.split.split.split.split.split.split:      ; preds = %if.end3.split.split.split.split.split, %if.end3.split.split.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !79

if.then.i:                                        ; preds = %if.end3.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 106816640), !dbg !80
  br label %if.end.i, !dbg !80

if.end.i:                                         ; preds = %if.then.i, %if.end3.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 106815120), !dbg !82
  %48 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !82
  call void @__schedule__(i32 17, i32 133, i32 3, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !82
  %49 = load i32, i32* @timerCount, align 4, !dbg !82
  %50 = icmp eq i8* null, %48, !dbg !84
  br i1 %50, label %if.end.i.split.split, label %if.end.i.split, !dbg !84

if.end.i.split:                                   ; preds = %if.end.i
  %51 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !84
  %52 = call i8* @_sym_build_equal(i8* %48, i8* %51), !dbg !84
  br label %if.end.i.split.split, !dbg !84

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %53 = phi i8* [ null, %if.end.i ], [ %52, %if.end.i.split ], !dbg !84
  %cmp1.i = icmp eq i32 %49, 0, !dbg !84
  %54 = icmp eq i8* null, %53, !dbg !85
  br i1 %54, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !85

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %53, i1 %cmp1.i, i64 106815552, i32 3, i32 3, i32 133), !dbg !85
  br label %if.end.i.split.split.split.split, !dbg !85

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %Timer_B_isr.exit, !dbg !85

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 106816192), !dbg !86
  %55 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !86
  call void @__schedule__(i32 18, i32 134, i32 3, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !86
  %56 = load i32, i32* @LED_0, align 4, !dbg !86
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %55, i1 true), !dbg !88
  call void @__schedule__(i32 19, i32 134, i32 3, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !88
  store i32 %56, i32* @P1OUT, align 4, !dbg !88
  br label %Timer_B_isr.exit, !dbg !89

Timer_B_isr.exit:                                 ; preds = %if.then2.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 106806944), !dbg !90
  %57 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !90
  call void @__schedule__(i32 20, i32 136, i32 3, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !90
  %58 = load i32, i32* @cnt2, align 4, !dbg !90
  %59 = icmp eq i8* null, %57, !dbg !90
  br i1 %59, label %Timer_B_isr.exit.split.split, label %Timer_B_isr.exit.split, !dbg !90

Timer_B_isr.exit.split:                           ; preds = %Timer_B_isr.exit
  %60 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !90
  %61 = call i8* @_sym_build_add(i8* %57, i8* %60), !dbg !90
  br label %Timer_B_isr.exit.split.split, !dbg !90

Timer_B_isr.exit.split.split:                     ; preds = %Timer_B_isr.exit.split, %Timer_B_isr.exit
  %62 = phi i8* [ null, %Timer_B_isr.exit ], [ %61, %Timer_B_isr.exit.split ], !dbg !90
  %inc.i = add nsw i32 %58, 1, !dbg !90
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %62, i1 true), !dbg !90
  call void @__schedule__(i32 21, i32 136, i32 3, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !90
  store i32 %inc.i, i32* @cnt2, align 4, !dbg !90
  %63 = bitcast i32* %callId.addr.i to i8*, !dbg !91
  call void @__schedule__(i32 -1, i32 118, i32 3, i32 3, i8* null, i32 -1), !dbg !92
  ret void, !dbg !92
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @Timer_B_isr(i32 %callId) #0 !dbg !72 {
entry:
  %callId.addr = alloca i32, align 4
  store i32 %callId, i32* %callId.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %callId.addr, metadata !93, metadata !DIExpression()), !dbg !94
  store i32 1, i32* @timerCount, align 4, !dbg !95
  %0 = load i32, i32* @timerCount, align 4, !dbg !96
  %cmp = icmp ne i32 %0, 0, !dbg !97
  br i1 %cmp, label %if.then, label %if.end, !dbg !98

if.then:                                          ; preds = %entry
  br label %if.end, !dbg !99

if.end:                                           ; preds = %if.then, %entry
  %1 = load i32, i32* @timerCount, align 4, !dbg !100
  %cmp1 = icmp eq i32 %1, 0, !dbg !101
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !102

if.then2:                                         ; preds = %if.end
  %2 = load i32, i32* @LED_0, align 4, !dbg !103
  store i32 %2, i32* @P1OUT, align 4, !dbg !104
  br label %if.end3, !dbg !105

if.end3:                                          ; preds = %if.then2, %if.end
  %3 = load i32, i32* @cnt2, align 4, !dbg !106
  %inc = add nsw i32 %3, 1, !dbg !106
  store i32 %inc, i32* @cnt2, align 4, !dbg !106
  ret void, !dbg !107
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr1() #0 !dbg !108 {
entry:
  call void @_sym_notify_basic_block(i64 106690016), !dbg !109
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !109
  call void @__schedule__(i32 22, i32 147, i32 0, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !109
  %1 = load i32, i32* @timerCount, align 4, !dbg !109
  %2 = icmp eq i8* null, %0, !dbg !109
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !109

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !109
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !109
  br label %entry.split.split, !dbg !109

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !109
  %inc = add i32 %1, 1, !dbg !109
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* %5, i1 true), !dbg !109
  call void @__schedule__(i32 23, i32 147, i32 0, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !109
  store i32 %inc, i32* @timerCount, align 4, !dbg !109
  %6 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !110
  call void @__schedule__(i32 24, i32 148, i32 0, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !110
  %7 = load i32, i32* @cnt4, align 4, !dbg !110
  %8 = icmp eq i8* null, %6, !dbg !110
  br i1 %8, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !110

entry.split.split.split:                          ; preds = %entry.split.split
  %9 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !110
  %10 = call i8* @_sym_build_add(i8* %6, i8* %9), !dbg !110
  br label %entry.split.split.split.split, !dbg !110

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %11 = phi i8* [ null, %entry.split.split ], [ %10, %entry.split.split.split ], !dbg !110
  %inc1 = add nsw i32 %7, 1, !dbg !110
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %11, i1 true), !dbg !110
  call void @__schedule__(i32 25, i32 148, i32 0, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !110
  store i32 %inc1, i32* @cnt4, align 4, !dbg !110
  call void @__schedule__(i32 -1, i32 151, i32 0, i32 3, i8* null, i32 -1), !dbg !111
  ret void, !dbg !111
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr2() #0 !dbg !112 {
entry:
  call void @_sym_notify_basic_block(i64 106693872), !dbg !113
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !113
  call void @__schedule__(i32 26, i32 161, i32 1, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !113
  store i32 1, i32* @timerCount, align 4, !dbg !113
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !114
  call void @__schedule__(i32 27, i32 165, i32 1, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !114
  %1 = load i32, i32* @timerCount, align 4, !dbg !114
  %2 = icmp eq i8* null, %0, !dbg !116
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !116

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !116
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !116
  br label %entry.split.split, !dbg !116

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !116
  %cmp = icmp ne i32 %1, 0, !dbg !116
  %6 = icmp eq i8* null, %5, !dbg !117
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !117

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 106696240, i32 4, i32 1, i32 165), !dbg !117
  br label %entry.split.split.split.split, !dbg !117

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !117

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 106694288), !dbg !118
  br label %if.end, !dbg !118

if.end:                                           ; preds = %if.then, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 106694368), !dbg !120
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !120
  call void @__schedule__(i32 28, i32 168, i32 1, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !120
  %8 = load i32, i32* @timerCount, align 4, !dbg !120
  %9 = icmp eq i8* null, %7, !dbg !122
  br i1 %9, label %if.end.split.split, label %if.end.split, !dbg !122

if.end.split:                                     ; preds = %if.end
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !122
  %11 = call i8* @_sym_build_equal(i8* %7, i8* %10), !dbg !122
  br label %if.end.split.split, !dbg !122

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %12 = phi i8* [ null, %if.end ], [ %11, %if.end.split ], !dbg !122
  %cmp1 = icmp eq i32 %8, 0, !dbg !122
  %13 = icmp eq i8* null, %12, !dbg !123
  br i1 %13, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !123

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %cmp1, i64 106696976, i32 5, i32 1, i32 168), !dbg !123
  br label %if.end.split.split.split.split, !dbg !123

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !123

if.then2:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 106694448), !dbg !124
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !124
  call void @__schedule__(i32 29, i32 169, i32 1, i32 0, i8* bitcast (i32* @LED_0 to i8*), i32 4), !dbg !124
  %15 = load i32, i32* @LED_0, align 4, !dbg !124
  call void @_sym_write_memory(i64 ptrtoint (i32* @P1OUT to i64), i64 4, i8* %14, i1 true), !dbg !126
  call void @__schedule__(i32 30, i32 169, i32 1, i32 1, i8* bitcast (i32* @P1OUT to i8*), i32 4), !dbg !126
  store i32 %15, i32* @P1OUT, align 4, !dbg !126
  br label %if.end3, !dbg !127

if.end3:                                          ; preds = %if.then2, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 106694528), !dbg !128
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !128
  call void @__schedule__(i32 31, i32 171, i32 1, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !128
  %17 = load i32, i32* @cnt3, align 4, !dbg !128
  %18 = icmp eq i8* null, %16, !dbg !128
  br i1 %18, label %if.end3.split.split, label %if.end3.split, !dbg !128

if.end3.split:                                    ; preds = %if.end3
  %19 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !128
  %20 = call i8* @_sym_build_add(i8* %16, i8* %19), !dbg !128
  br label %if.end3.split.split, !dbg !128

if.end3.split.split:                              ; preds = %if.end3.split, %if.end3
  %21 = phi i8* [ null, %if.end3 ], [ %20, %if.end3.split ], !dbg !128
  %inc = add nsw i32 %17, 1, !dbg !128
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %21, i1 true), !dbg !128
  call void @__schedule__(i32 32, i32 171, i32 1, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !128
  store i32 %inc, i32* @cnt3, align 4, !dbg !128
  call void @__schedule__(i32 -1, i32 173, i32 1, i32 3, i8* null, i32 -1), !dbg !129
  ret void, !dbg !129
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr3() #0 !dbg !130 {
entry:
  call void @_sym_notify_basic_block(i64 106698112), !dbg !131
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !131
  call void @__schedule__(i32 33, i32 182, i32 2, i32 1, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !131
  store i32 0, i32* @timerCount, align 4, !dbg !131
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i1 true), !dbg !132
  call void @__schedule__(i32 34, i32 186, i32 2, i32 0, i8* bitcast (i32* @timerCount to i8*), i32 4), !dbg !132
  %1 = load i32, i32* @timerCount, align 4, !dbg !132
  %2 = icmp eq i8* null, %0, !dbg !134
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !134

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !134
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !134
  br label %entry.split.split, !dbg !134

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !134
  %cmp = icmp ne i32 %1, 0, !dbg !134
  %6 = icmp eq i8* null, %5, !dbg !135
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !135

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 106700992, i32 6, i32 2, i32 186), !dbg !135
  br label %entry.split.split.split.split, !dbg !135

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !135

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 106698736), !dbg !136
  call void @_sym_notify_call(i64 106662576), !dbg !136
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !136
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !136
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !136
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !136
  call void @__dd4av_assert_fail__(i32 187, i32 2), !dbg !136
  call void @_sym_notify_ret(i64 106662576), !dbg !136
  unreachable, !dbg !136

if.end:                                           ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 106698816), !dbg !140
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i1 true), !dbg !140
  call void @__schedule__(i32 35, i32 189, i32 2, i32 0, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !140
  %8 = load i32, i32* @cnt5, align 4, !dbg !140
  %9 = icmp eq i8* null, %7, !dbg !140
  br i1 %9, label %if.end.split.split, label %if.end.split, !dbg !140

if.end.split:                                     ; preds = %if.end
  %10 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !140
  %11 = call i8* @_sym_build_add(i8* %7, i8* %10), !dbg !140
  br label %if.end.split.split, !dbg !140

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %12 = phi i8* [ null, %if.end ], [ %11, %if.end.split ], !dbg !140
  %inc = add nsw i32 %8, 1, !dbg !140
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i8* %12, i1 true), !dbg !140
  call void @__schedule__(i32 36, i32 189, i32 2, i32 1, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !140
  store i32 %inc, i32* @cnt5, align 4, !dbg !140
  call void @__schedule__(i32 -1, i32 191, i32 2, i32 3, i8* null, i32 -1), !dbg !141
  ret void, !dbg !141
}

; Function Attrs: noreturn nounwind
declare dso_local void @__assert_fail(i8*, i8*, i32, i8*) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !142 {
entry:
  call void @_sym_notify_basic_block(i64 106701744), !dbg !143
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @WDTPW to i64), i64 4, i1 true), !dbg !143
  %1 = load i32, i32* @WDTPW, align 4, !dbg !143
  %2 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @WDTHOLD to i64), i64 4, i1 true), !dbg !144
  %3 = load i32, i32* @WDTHOLD, align 4, !dbg !144
  %4 = icmp eq i8* null, %0, !dbg !145
  %5 = icmp eq i8* null, %2, !dbg !145
  %6 = and i1 %4, %5, !dbg !145
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !145

entry.split:                                      ; preds = %entry
  br i1 %4, label %7, label %10, !dbg !145

7:                                                ; preds = %entry.split
  %8 = zext i32 %1 to i64, !dbg !145
  %9 = call i8* @_sym_build_integer(i64 %8, i8 32), !dbg !145
  br label %10, !dbg !145

10:                                               ; preds = %7, %entry.split
  %11 = phi i8* [ %0, %entry.split ], [ %9, %7 ], !dbg !145
  br i1 %5, label %12, label %15, !dbg !145

12:                                               ; preds = %10
  %13 = zext i32 %3 to i64, !dbg !145
  %14 = call i8* @_sym_build_integer(i64 %13, i8 32), !dbg !145
  br label %15, !dbg !145

15:                                               ; preds = %12, %10
  %16 = phi i8* [ %2, %10 ], [ %14, %12 ], !dbg !145
  %17 = call i8* @_sym_build_add(i8* %11, i8* %16), !dbg !145
  br label %entry.split.split, !dbg !145

entry.split.split:                                ; preds = %15, %entry
  %18 = phi i8* [ null, %entry ], [ %17, %15 ], !dbg !145
  %add = add nsw i32 %1, %3, !dbg !145
  call void @_sym_write_memory(i64 ptrtoint (i32* @WDTCTL to i64), i64 4, i8* %18, i1 true), !dbg !146
  store i32 %add, i32* @WDTCTL, align 4, !dbg !146
  %19 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !147
  %20 = load i32, i32* @LED_0, align 4, !dbg !147
  %21 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !148
  %22 = load i32, i32* @LED_1, align 4, !dbg !148
  %23 = icmp eq i8* null, %19, !dbg !149
  %24 = icmp eq i8* null, %21, !dbg !149
  %25 = and i1 %23, %24, !dbg !149
  br i1 %25, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !149

entry.split.split.split:                          ; preds = %entry.split.split
  br i1 %23, label %26, label %29, !dbg !149

26:                                               ; preds = %entry.split.split.split
  %27 = zext i32 %20 to i64, !dbg !149
  %28 = call i8* @_sym_build_integer(i64 %27, i8 32), !dbg !149
  br label %29, !dbg !149

29:                                               ; preds = %26, %entry.split.split.split
  %30 = phi i8* [ %19, %entry.split.split.split ], [ %28, %26 ], !dbg !149
  br i1 %24, label %31, label %34, !dbg !149

31:                                               ; preds = %29
  %32 = zext i32 %22 to i64, !dbg !149
  %33 = call i8* @_sym_build_integer(i64 %32, i8 32), !dbg !149
  br label %34, !dbg !149

34:                                               ; preds = %31, %29
  %35 = phi i8* [ %21, %29 ], [ %33, %31 ], !dbg !149
  %36 = call i8* @_sym_build_add(i8* %30, i8* %35), !dbg !149
  br label %entry.split.split.split.split, !dbg !149

entry.split.split.split.split:                    ; preds = %34, %entry.split.split
  %37 = phi i8* [ null, %entry.split.split ], [ %36, %34 ], !dbg !149
  %add1 = add nsw i32 %20, %22, !dbg !149
  call void @_sym_write_memory(i64 ptrtoint (i32* @LED_DIR to i64), i64 4, i8* %37, i1 true), !dbg !150
  store i32 %add1, i32* @LED_DIR, align 4, !dbg !150
  %38 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_0 to i64), i64 4, i1 true), !dbg !151
  %39 = load i32, i32* @LED_0, align 4, !dbg !151
  %40 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @LED_1 to i64), i64 4, i1 true), !dbg !152
  %41 = load i32, i32* @LED_1, align 4, !dbg !152
  %42 = icmp eq i8* null, %38, !dbg !153
  %43 = icmp eq i8* null, %40, !dbg !153
  %44 = and i1 %42, %43, !dbg !153
  br i1 %44, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !153

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  br i1 %42, label %45, label %48, !dbg !153

45:                                               ; preds = %entry.split.split.split.split.split
  %46 = zext i32 %39 to i64, !dbg !153
  %47 = call i8* @_sym_build_integer(i64 %46, i8 32), !dbg !153
  br label %48, !dbg !153

48:                                               ; preds = %45, %entry.split.split.split.split.split
  %49 = phi i8* [ %38, %entry.split.split.split.split.split ], [ %47, %45 ], !dbg !153
  br i1 %43, label %50, label %53, !dbg !153

50:                                               ; preds = %48
  %51 = zext i32 %41 to i64, !dbg !153
  %52 = call i8* @_sym_build_integer(i64 %51, i8 32), !dbg !153
  br label %53, !dbg !153

53:                                               ; preds = %50, %48
  %54 = phi i8* [ %40, %48 ], [ %52, %50 ], !dbg !153
  %55 = call i8* @_sym_build_add(i8* %49, i8* %54), !dbg !153
  br label %entry.split.split.split.split.split.split, !dbg !153

entry.split.split.split.split.split.split:        ; preds = %53, %entry.split.split.split.split
  %56 = phi i8* [ null, %entry.split.split.split.split ], [ %55, %53 ], !dbg !153
  %add2 = add nsw i32 %39, %41, !dbg !153
  %57 = icmp eq i8* null, %56, !dbg !154
  %58 = and i1 true, %57, !dbg !154
  br i1 %58, label %entry.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split, !dbg !154

entry.split.split.split.split.split.split.split:  ; preds = %entry.split.split.split.split.split.split
  %59 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !154
  %60 = call i8* @_sym_build_add(i8* %59, i8* %56), !dbg !154
  br label %entry.split.split.split.split.split.split.split.split, !dbg !154

entry.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split
  %61 = phi i8* [ null, %entry.split.split.split.split.split.split ], [ %60, %entry.split.split.split.split.split.split.split ], !dbg !154
  %add3 = add nsw i32 1, %add2, !dbg !154
  call void @_sym_write_memory(i64 ptrtoint (i32* @LED_OUT to i64), i64 4, i8* %61, i1 true), !dbg !155
  store i32 %add3, i32* @LED_OUT, align 4, !dbg !155
  %62 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @CCIE to i64), i64 4, i1 true), !dbg !156
  %63 = load i32, i32* @CCIE, align 4, !dbg !156
  call void @_sym_write_memory(i64 ptrtoint (i32* @CCTL0 to i64), i64 4, i8* %62, i1 true), !dbg !157
  store i32 %63, i32* @CCTL0, align 4, !dbg !157
  %64 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @TASSEL_2 to i64), i64 4, i1 true), !dbg !158
  %65 = load i32, i32* @TASSEL_2, align 4, !dbg !158
  %66 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @MC_2 to i64), i64 4, i1 true), !dbg !159
  %67 = load i32, i32* @MC_2, align 4, !dbg !159
  %68 = icmp eq i8* null, %64, !dbg !160
  %69 = icmp eq i8* null, %66, !dbg !160
  %70 = and i1 %68, %69, !dbg !160
  br i1 %70, label %entry.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split, !dbg !160

entry.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split
  br i1 %68, label %71, label %74, !dbg !160

71:                                               ; preds = %entry.split.split.split.split.split.split.split.split.split
  %72 = zext i32 %65 to i64, !dbg !160
  %73 = call i8* @_sym_build_integer(i64 %72, i8 32), !dbg !160
  br label %74, !dbg !160

74:                                               ; preds = %71, %entry.split.split.split.split.split.split.split.split.split
  %75 = phi i8* [ %64, %entry.split.split.split.split.split.split.split.split.split ], [ %73, %71 ], !dbg !160
  br i1 %69, label %76, label %79, !dbg !160

76:                                               ; preds = %74
  %77 = zext i32 %67 to i64, !dbg !160
  %78 = call i8* @_sym_build_integer(i64 %77, i8 32), !dbg !160
  br label %79, !dbg !160

79:                                               ; preds = %76, %74
  %80 = phi i8* [ %66, %74 ], [ %78, %76 ], !dbg !160
  %81 = call i8* @_sym_build_add(i8* %75, i8* %80), !dbg !160
  br label %entry.split.split.split.split.split.split.split.split.split.split, !dbg !160

entry.split.split.split.split.split.split.split.split.split.split: ; preds = %79, %entry.split.split.split.split.split.split.split.split
  %82 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split ], [ %81, %79 ], !dbg !160
  %add4 = add nsw i32 %65, %67, !dbg !160
  call void @_sym_write_memory(i64 ptrtoint (i32* @TACTL to i64), i64 4, i8* %82, i1 true), !dbg !161
  store i32 %add4, i32* @TACTL, align 4, !dbg !161
  call void @_sym_write_memory(i64 ptrtoint (i32* @timerCount to i64), i64 4, i8* null, i1 true), !dbg !162
  store i32 0, i32* @timerCount, align 4, !dbg !162
  ret void, !dbg !163
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !164 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  %0 = load i32, i32* @WDTPW, align 4, !dbg !167
  %1 = load i32, i32* @WDTHOLD, align 4, !dbg !168
  %add = add nsw i32 %0, %1, !dbg !169
  store i32 %add, i32* @WDTCTL, align 4, !dbg !170
  %2 = load i32, i32* @LED_0, align 4, !dbg !171
  %3 = load i32, i32* @LED_1, align 4, !dbg !172
  %add1 = add nsw i32 %2, %3, !dbg !173
  store i32 %add1, i32* @LED_DIR, align 4, !dbg !174
  %4 = load i32, i32* @LED_0, align 4, !dbg !175
  %5 = load i32, i32* @LED_1, align 4, !dbg !176
  %add2 = add nsw i32 %4, %5, !dbg !177
  %add3 = add nsw i32 1, %add2, !dbg !178
  store i32 %add3, i32* @LED_OUT, align 4, !dbg !179
  %6 = load i32, i32* @CCIE, align 4, !dbg !180
  store i32 %6, i32* @CCTL0, align 4, !dbg !181
  %7 = load i32, i32* @TASSEL_2, align 4, !dbg !182
  %8 = load i32, i32* @MC_2, align 4, !dbg !183
  %add4 = add nsw i32 %7, %8, !dbg !184
  store i32 %add4, i32* @TACTL, align 4, !dbg !185
  store i32 0, i32* @timerCount, align 4, !dbg !186
  ret i32 0, !dbg !187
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
  store i32 0, i32* @LED_1, align 4
  store i32 0, i32* @P1OUT, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @cnt3, align 4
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
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { noreturn nounwind "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { argmemonly nofree nosync nounwind willreturn }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!46, !47, !48}
!llvm.ident = !{!49}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "timerCount", scope: !2, file: !3, line: 70, type: !45, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "blink3.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AS_NI/blink3")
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
!50 = distinct !DISubprogram(name: "task_main", scope: !3, file: !3, line: 98, type: !51, scopeLine: 99, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!51 = !DISubroutineType(types: !52)
!52 = !{null}
!53 = !DILocation(line: 105, column: 20, scope: !50)
!54 = !DILocation(line: 109, column: 13, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !3, line: 109, column: 13)
!56 = !DILocation(line: 109, column: 24, scope: !55)
!57 = !DILocation(line: 109, column: 13, scope: !50)
!58 = !DILocation(line: 111, column: 9, scope: !59)
!59 = distinct !DILexicalBlock(scope: !55, file: !3, line: 109, column: 30)
!60 = !DILocation(line: 112, column: 12, scope: !61)
!61 = distinct !DILexicalBlock(scope: !50, file: !3, line: 112, column: 12)
!62 = !DILocation(line: 112, column: 23, scope: !61)
!63 = !DILocation(line: 112, column: 12, scope: !50)
!64 = !DILocation(line: 113, column: 22, scope: !65)
!65 = distinct !DILexicalBlock(scope: !61, file: !3, line: 112, column: 29)
!66 = !DILocation(line: 113, column: 30, scope: !65)
!67 = !DILocation(line: 113, column: 28, scope: !65)
!68 = !DILocation(line: 113, column: 19, scope: !65)
!69 = !DILocation(line: 114, column: 9, scope: !65)
!70 = !DILocation(line: 115, column: 13, scope: !50)
!71 = !DILocation(line: 126, column: 20, scope: !72, inlinedAt: !75)
!72 = distinct !DISubprogram(name: "Timer_B_isr", scope: !3, file: !3, line: 122, type: !73, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!73 = !DISubroutineType(types: !74)
!74 = !{null, !8}
!75 = distinct !DILocation(line: 117, column: 5, scope: !50)
!76 = !DILocation(line: 130, column: 13, scope: !77, inlinedAt: !75)
!77 = distinct !DILexicalBlock(scope: !72, file: !3, line: 130, column: 13)
!78 = !DILocation(line: 130, column: 24, scope: !77, inlinedAt: !75)
!79 = !DILocation(line: 130, column: 13, scope: !72, inlinedAt: !75)
!80 = !DILocation(line: 132, column: 9, scope: !81, inlinedAt: !75)
!81 = distinct !DILexicalBlock(scope: !77, file: !3, line: 130, column: 30)
!82 = !DILocation(line: 133, column: 13, scope: !83, inlinedAt: !75)
!83 = distinct !DILexicalBlock(scope: !72, file: !3, line: 133, column: 13)
!84 = !DILocation(line: 133, column: 24, scope: !83, inlinedAt: !75)
!85 = !DILocation(line: 133, column: 13, scope: !72, inlinedAt: !75)
!86 = !DILocation(line: 134, column: 22, scope: !87, inlinedAt: !75)
!87 = distinct !DILexicalBlock(scope: !83, file: !3, line: 133, column: 30)
!88 = !DILocation(line: 134, column: 20, scope: !87, inlinedAt: !75)
!89 = !DILocation(line: 135, column: 9, scope: !87, inlinedAt: !75)
!90 = !DILocation(line: 136, column: 13, scope: !72, inlinedAt: !75)
!91 = !DILocation(line: 138, column: 1, scope: !72, inlinedAt: !75)
!92 = !DILocation(line: 118, column: 1, scope: !50)
!93 = !DILocalVariable(name: "callId", arg: 1, scope: !72, file: !3, line: 122, type: !8)
!94 = !DILocation(line: 122, column: 22, scope: !72)
!95 = !DILocation(line: 126, column: 20, scope: !72)
!96 = !DILocation(line: 130, column: 13, scope: !77)
!97 = !DILocation(line: 130, column: 24, scope: !77)
!98 = !DILocation(line: 130, column: 13, scope: !72)
!99 = !DILocation(line: 132, column: 9, scope: !81)
!100 = !DILocation(line: 133, column: 13, scope: !83)
!101 = !DILocation(line: 133, column: 24, scope: !83)
!102 = !DILocation(line: 133, column: 13, scope: !72)
!103 = !DILocation(line: 134, column: 22, scope: !87)
!104 = !DILocation(line: 134, column: 20, scope: !87)
!105 = !DILocation(line: 135, column: 9, scope: !87)
!106 = !DILocation(line: 136, column: 13, scope: !72)
!107 = !DILocation(line: 138, column: 1, scope: !72)
!108 = distinct !DISubprogram(name: "isr1", scope: !3, file: !3, line: 142, type: !51, scopeLine: 143, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!109 = !DILocation(line: 147, column: 20, scope: !108)
!110 = !DILocation(line: 148, column: 13, scope: !108)
!111 = !DILocation(line: 151, column: 1, scope: !108)
!112 = distinct !DISubprogram(name: "isr2", scope: !3, file: !3, line: 155, type: !51, scopeLine: 156, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!113 = !DILocation(line: 161, column: 20, scope: !112)
!114 = !DILocation(line: 165, column: 13, scope: !115)
!115 = distinct !DILexicalBlock(scope: !112, file: !3, line: 165, column: 13)
!116 = !DILocation(line: 165, column: 24, scope: !115)
!117 = !DILocation(line: 165, column: 13, scope: !112)
!118 = !DILocation(line: 167, column: 9, scope: !119)
!119 = distinct !DILexicalBlock(scope: !115, file: !3, line: 165, column: 30)
!120 = !DILocation(line: 168, column: 13, scope: !121)
!121 = distinct !DILexicalBlock(scope: !112, file: !3, line: 168, column: 13)
!122 = !DILocation(line: 168, column: 24, scope: !121)
!123 = !DILocation(line: 168, column: 13, scope: !112)
!124 = !DILocation(line: 169, column: 22, scope: !125)
!125 = distinct !DILexicalBlock(scope: !121, file: !3, line: 168, column: 30)
!126 = !DILocation(line: 169, column: 20, scope: !125)
!127 = !DILocation(line: 170, column: 9, scope: !125)
!128 = !DILocation(line: 171, column: 13, scope: !112)
!129 = !DILocation(line: 173, column: 1, scope: !112)
!130 = distinct !DISubprogram(name: "isr3", scope: !3, file: !3, line: 179, type: !51, scopeLine: 180, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!131 = !DILocation(line: 182, column: 20, scope: !130)
!132 = !DILocation(line: 186, column: 13, scope: !133)
!133 = distinct !DILexicalBlock(scope: !130, file: !3, line: 186, column: 13)
!134 = !DILocation(line: 186, column: 24, scope: !133)
!135 = !DILocation(line: 186, column: 13, scope: !130)
!136 = !DILocation(line: 187, column: 13, scope: !137)
!137 = distinct !DILexicalBlock(scope: !138, file: !3, line: 187, column: 13)
!138 = distinct !DILexicalBlock(scope: !139, file: !3, line: 187, column: 13)
!139 = distinct !DILexicalBlock(scope: !133, file: !3, line: 186, column: 30)
!140 = !DILocation(line: 189, column: 13, scope: !130)
!141 = !DILocation(line: 191, column: 1, scope: !130)
!142 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 192, type: !51, scopeLine: 192, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!143 = !DILocation(line: 193, column: 14, scope: !142)
!144 = !DILocation(line: 193, column: 22, scope: !142)
!145 = !DILocation(line: 193, column: 20, scope: !142)
!146 = !DILocation(line: 193, column: 12, scope: !142)
!147 = !DILocation(line: 195, column: 15, scope: !142)
!148 = !DILocation(line: 195, column: 23, scope: !142)
!149 = !DILocation(line: 195, column: 21, scope: !142)
!150 = !DILocation(line: 195, column: 13, scope: !142)
!151 = !DILocation(line: 197, column: 20, scope: !142)
!152 = !DILocation(line: 197, column: 26, scope: !142)
!153 = !DILocation(line: 197, column: 25, scope: !142)
!154 = !DILocation(line: 197, column: 17, scope: !142)
!155 = !DILocation(line: 197, column: 13, scope: !142)
!156 = !DILocation(line: 199, column: 13, scope: !142)
!157 = !DILocation(line: 199, column: 11, scope: !142)
!158 = !DILocation(line: 200, column: 13, scope: !142)
!159 = !DILocation(line: 200, column: 24, scope: !142)
!160 = !DILocation(line: 200, column: 22, scope: !142)
!161 = !DILocation(line: 200, column: 11, scope: !142)
!162 = !DILocation(line: 202, column: 16, scope: !142)
!163 = !DILocation(line: 203, column: 1, scope: !142)
!164 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 204, type: !165, scopeLine: 205, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!165 = !DISubroutineType(types: !166)
!166 = !{!8}
!167 = !DILocation(line: 206, column: 14, scope: !164)
!168 = !DILocation(line: 206, column: 22, scope: !164)
!169 = !DILocation(line: 206, column: 20, scope: !164)
!170 = !DILocation(line: 206, column: 12, scope: !164)
!171 = !DILocation(line: 208, column: 15, scope: !164)
!172 = !DILocation(line: 208, column: 23, scope: !164)
!173 = !DILocation(line: 208, column: 21, scope: !164)
!174 = !DILocation(line: 208, column: 13, scope: !164)
!175 = !DILocation(line: 210, column: 20, scope: !164)
!176 = !DILocation(line: 210, column: 26, scope: !164)
!177 = !DILocation(line: 210, column: 25, scope: !164)
!178 = !DILocation(line: 210, column: 17, scope: !164)
!179 = !DILocation(line: 210, column: 13, scope: !164)
!180 = !DILocation(line: 212, column: 13, scope: !164)
!181 = !DILocation(line: 212, column: 11, scope: !164)
!182 = !DILocation(line: 213, column: 13, scope: !164)
!183 = !DILocation(line: 213, column: 24, scope: !164)
!184 = !DILocation(line: 213, column: 22, scope: !164)
!185 = !DILocation(line: 213, column: 11, scope: !164)
!186 = !DILocation(line: 215, column: 16, scope: !164)
!187 = !DILocation(line: 219, column: 5, scope: !164)
