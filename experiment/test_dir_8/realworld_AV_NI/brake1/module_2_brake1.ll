; ModuleID = 'module_1_brake1.ll'
source_filename = "brake1.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@brake_acc_nodiv_ctrl_B_local_ABS_FL_Wheel_Threshold_10kmh = dso_local global i32 100, align 4, !dbg !0
@brake_acc_nodiv_ctrl_B_local_ABS_RL_Wheel_Threshold_10kmh = dso_local global i32 100, align 4, !dbg !6
@brake_acc_nodiv_ctrl_B_local_ABS_RR_Wheel_Threshold_10kmh = dso_local global i32 100, align 4, !dbg !9
@brake_acc_nodiv_ctrl_B_local_ABS_FR_Wheel_Threshold_10kmh = dso_local global i32 100, align 4, !dbg !11
@test_global_condition1 = dso_local global i32 0, align 4, !dbg !100
@test_global_var1 = dso_local global i32 0, align 4, !dbg !94
@test_global_condition2 = dso_local global i32 0, align 4, !dbg !102
@test_global_var2 = dso_local global i32 0, align 4, !dbg !96
@cnt1 = dso_local global i32 0, align 4, !dbg !83
@brake_acc_nodiv_ctrl_P_RT_X0 = dso_local global i32 0, align 4, !dbg !27
@brake_acc_nodiv_ctrl_B_local_RT_h = dso_local global i32 0, align 4, !dbg !13
@brake_acc_nodiv_ctrl_P_RT4_X0 = dso_local global i32 0, align 4, !dbg !29
@brake_acc_nodiv_ctrl_B_local_RT4 = dso_local global i32 0, align 4, !dbg !17
@brake_acc_nodiv_ctrl_P_RT1_X0 = dso_local global i32 0, align 4, !dbg !31
@brake_acc_nodiv_ctrl_B_local_RT1 = dso_local global i32 0, align 4, !dbg !19
@brake_acc_nodiv_ctrl_P_RT2_X0 = dso_local global i32 0, align 4, !dbg !33
@brake_acc_nodiv_ctrl_B_local_RT2 = dso_local global i32 0, align 4, !dbg !21
@brake_acc_nodiv_ctrl_P_RT3_X0 = dso_local global i32 0, align 4, !dbg !35
@brake_acc_nodiv_ctrl_B_local_RT3 = dso_local global i32 0, align 4, !dbg !23
@brake_acc_nodiv_ctrl_P_Distribution_Gain1 = dso_local global i32 0, align 4, !dbg !41
@brake_acc_nodiv_ctrl_B_local_RT14 = dso_local global i32 0, align 4, !dbg !25
@Distribution_idx = dso_local global i32 0, align 4, !dbg !77
@brake_acc_nodiv_ctrl_P_Distribution_Gain2 = dso_local global i32 0, align 4, !dbg !43
@Distribution_idx_0 = dso_local global i32 0, align 4, !dbg !79
@brake_acc_nodiv_ctrl_P_Distribution_Gain3 = dso_local global i32 0, align 4, !dbg !45
@Distribution_idx_1 = dso_local global i32 0, align 4, !dbg !81
@RT9 = dso_local global i32 0, align 4, !dbg !55
@RT10 = dso_local global i32 0, align 4, !dbg !57
@vkmh = dso_local global i32 0, align 4, !dbg !53
@RT11 = dso_local global i32 0, align 4, !dbg !59
@RT12 = dso_local global i32 0, align 4, !dbg !61
@brake_acc_nodiv_ctrl_P_average_rpm_Gain = dso_local global i32 0, align 4, !dbg !47
@brake_acc_nodiv_ctrl_P_wgrads_Gain = dso_local global i32 0, align 4, !dbg !49
@brake_acc_nodiv_ctrl_P_vkmh_Gain = dso_local global i32 0, align 4, !dbg !51
@test_global_array = dso_local global [10000 x i32] zeroinitializer, align 16, !dbg !89
@test_global_condition3 = dso_local global i32 0, align 4, !dbg !104
@test_global_condition4 = dso_local global i32 0, align 4, !dbg !106
@brake_acc_nodiv_ctrl_P_Distribution_Gain0 = dso_local global i32 0, align 4, !dbg !39
@RT_Buffer0 = dso_local global i32 0, align 4, !dbg !65
@RT4_Buffer0 = dso_local global i32 0, align 4, !dbg !75
@RT1_Buffer0 = dso_local global i32 0, align 4, !dbg !69
@RT2_Buffer0 = dso_local global i32 0, align 4, !dbg !71
@RT3_Buffer0 = dso_local global i32 0, align 4, !dbg !73
@cnt2 = dso_local global i32 0, align 4, !dbg !85
@brake_acc_nodiv_ctrl_B_local_RTH = dso_local global i32 0, align 4, !dbg !15
@brake_acc_nodiv_ctrl_P_Gain1_Gain = dso_local global i32 0, align 4, !dbg !37
@RT14 = dso_local global i32 0, align 4, !dbg !63
@RT0_Buffer0 = dso_local global i32 0, align 4, !dbg !67
@cnt3 = dso_local global i32 0, align 4, !dbg !87
@test_global_var3 = dso_local global i32 0, align 4, !dbg !98
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [3 x void ()*] [void ()* @main_isr, void ()* @task_RR_Wheel, void ()* @task_compute]
@__thread_functions__ = constant void ()** getelementptr inbounds ([3 x void ()*], [3 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 3
@__thread_priorities_internal_array = private constant [3 x i32] [i32 0, i32 5, i32 6]
@__thread_priorities__ = constant i32* getelementptr inbounds ([3 x i32], [3 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @JudgeCondi() #0 !dbg !112 {
entry:
  %reader1 = alloca i32, align 4
  %reader2 = alloca i32, align 4
  %reader3 = alloca i32, align 4
  %reader4 = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %reader1, metadata !115, metadata !DIExpression()), !dbg !116
  call void @llvm.dbg.declare(metadata i32* %reader2, metadata !117, metadata !DIExpression()), !dbg !118
  call void @llvm.dbg.declare(metadata i32* %reader3, metadata !119, metadata !DIExpression()), !dbg !120
  call void @llvm.dbg.declare(metadata i32* %reader4, metadata !121, metadata !DIExpression()), !dbg !122
  %0 = load i32, i32* @test_global_condition1, align 4, !dbg !123
  %cmp = icmp eq i32 %0, 1, !dbg !125
  br i1 %cmp, label %if.then, label %if.end, !dbg !126

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @test_global_var1, align 4, !dbg !127
  store i32 %1, i32* %reader1, align 4, !dbg !128
  br label %if.end, !dbg !129

if.end:                                           ; preds = %if.then, %entry
  %2 = load i32, i32* @test_global_condition2, align 4, !dbg !130
  %cmp1 = icmp eq i32 %2, 1, !dbg !132
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !133

if.then2:                                         ; preds = %if.end
  %3 = load i32, i32* @test_global_var1, align 4, !dbg !134
  store i32 %3, i32* %reader2, align 4, !dbg !135
  br label %if.end3, !dbg !136

if.end3:                                          ; preds = %if.then2, %if.end
  %4 = load i32, i32* @test_global_var2, align 4, !dbg !137
  store i32 %4, i32* %reader3, align 4, !dbg !138
  %5 = load i32, i32* @test_global_var2, align 4, !dbg !139
  store i32 %5, i32* %reader4, align 4, !dbg !140
  ret void, !dbg !141
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_compute() #0 !dbg !142 {
entry:
  call void @_sym_notify_basic_block(i64 96505344), !dbg !143
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !143
  %1 = load i32, i32* @cnt1, align 4, !dbg !143
  %2 = icmp eq i8* null, %0, !dbg !143
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !143

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !143
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !143
  br label %entry.split.split, !dbg !143

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !143
  %inc = add nsw i32 %1, 1, !dbg !143
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %5, i1 true), !dbg !143
  store i32 %inc, i32* @cnt1, align 4, !dbg !143
  %6 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_RT_X0 to i64), i64 4, i1 true), !dbg !144
  %7 = load i32, i32* @brake_acc_nodiv_ctrl_P_RT_X0, align 4, !dbg !144
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT_h to i64), i64 4, i8* %6, i1 true), !dbg !145
  store i32 %7, i32* @brake_acc_nodiv_ctrl_B_local_RT_h, align 4, !dbg !145
  %8 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_RT4_X0 to i64), i64 4, i1 true), !dbg !146
  %9 = load i32, i32* @brake_acc_nodiv_ctrl_P_RT4_X0, align 4, !dbg !146
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT4 to i64), i64 4, i8* %8, i1 true), !dbg !147
  store i32 %9, i32* @brake_acc_nodiv_ctrl_B_local_RT4, align 4, !dbg !147
  %10 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_RT1_X0 to i64), i64 4, i1 true), !dbg !148
  %11 = load i32, i32* @brake_acc_nodiv_ctrl_P_RT1_X0, align 4, !dbg !148
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT1 to i64), i64 4, i8* %10, i1 true), !dbg !149
  store i32 %11, i32* @brake_acc_nodiv_ctrl_B_local_RT1, align 4, !dbg !149
  %12 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_RT2_X0 to i64), i64 4, i1 true), !dbg !150
  %13 = load i32, i32* @brake_acc_nodiv_ctrl_P_RT2_X0, align 4, !dbg !150
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT2 to i64), i64 4, i8* %12, i1 true), !dbg !151
  store i32 %13, i32* @brake_acc_nodiv_ctrl_B_local_RT2, align 4, !dbg !151
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_RT3_X0 to i64), i64 4, i1 true), !dbg !152
  %15 = load i32, i32* @brake_acc_nodiv_ctrl_P_RT3_X0, align 4, !dbg !152
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT3 to i64), i64 4, i8* %14, i1 true), !dbg !153
  store i32 %15, i32* @brake_acc_nodiv_ctrl_B_local_RT3, align 4, !dbg !153
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain1 to i64), i64 4, i1 true), !dbg !154
  %17 = load i32, i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain1, align 4, !dbg !154
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT14 to i64), i64 4, i1 true), !dbg !155
  %19 = load i32, i32* @brake_acc_nodiv_ctrl_B_local_RT14, align 4, !dbg !155
  %20 = icmp eq i8* null, %16, !dbg !156
  %21 = icmp eq i8* null, %18, !dbg !156
  %22 = and i1 %20, %21, !dbg !156
  br i1 %22, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !156

entry.split.split.split:                          ; preds = %entry.split.split
  br i1 %20, label %23, label %26, !dbg !156

23:                                               ; preds = %entry.split.split.split
  %24 = zext i32 %17 to i64, !dbg !156
  %25 = call i8* @_sym_build_integer(i64 %24, i8 32), !dbg !156
  br label %26, !dbg !156

26:                                               ; preds = %23, %entry.split.split.split
  %27 = phi i8* [ %16, %entry.split.split.split ], [ %25, %23 ], !dbg !156
  br i1 %21, label %28, label %31, !dbg !156

28:                                               ; preds = %26
  %29 = zext i32 %19 to i64, !dbg !156
  %30 = call i8* @_sym_build_integer(i64 %29, i8 32), !dbg !156
  br label %31, !dbg !156

31:                                               ; preds = %28, %26
  %32 = phi i8* [ %18, %26 ], [ %30, %28 ], !dbg !156
  %33 = call i8* @_sym_build_add(i8* %27, i8* %32), !dbg !156
  br label %entry.split.split.split.split, !dbg !156

entry.split.split.split.split:                    ; preds = %31, %entry.split.split
  %34 = phi i8* [ null, %entry.split.split ], [ %33, %31 ], !dbg !156
  %add = add nsw i32 %17, %19, !dbg !156
  call void @_sym_write_memory(i64 ptrtoint (i32* @Distribution_idx to i64), i64 4, i8* %34, i1 true), !dbg !157
  store i32 %add, i32* @Distribution_idx, align 4, !dbg !157
  %35 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain2 to i64), i64 4, i1 true), !dbg !158
  %36 = load i32, i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain2, align 4, !dbg !158
  %37 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT14 to i64), i64 4, i1 true), !dbg !159
  %38 = load i32, i32* @brake_acc_nodiv_ctrl_B_local_RT14, align 4, !dbg !159
  %39 = icmp eq i8* null, %35, !dbg !160
  %40 = icmp eq i8* null, %37, !dbg !160
  %41 = and i1 %39, %40, !dbg !160
  br i1 %41, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !160

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  br i1 %39, label %42, label %45, !dbg !160

42:                                               ; preds = %entry.split.split.split.split.split
  %43 = zext i32 %36 to i64, !dbg !160
  %44 = call i8* @_sym_build_integer(i64 %43, i8 32), !dbg !160
  br label %45, !dbg !160

45:                                               ; preds = %42, %entry.split.split.split.split.split
  %46 = phi i8* [ %35, %entry.split.split.split.split.split ], [ %44, %42 ], !dbg !160
  br i1 %40, label %47, label %50, !dbg !160

47:                                               ; preds = %45
  %48 = zext i32 %38 to i64, !dbg !160
  %49 = call i8* @_sym_build_integer(i64 %48, i8 32), !dbg !160
  br label %50, !dbg !160

50:                                               ; preds = %47, %45
  %51 = phi i8* [ %37, %45 ], [ %49, %47 ], !dbg !160
  %52 = call i8* @_sym_build_add(i8* %46, i8* %51), !dbg !160
  br label %entry.split.split.split.split.split.split, !dbg !160

entry.split.split.split.split.split.split:        ; preds = %50, %entry.split.split.split.split
  %53 = phi i8* [ null, %entry.split.split.split.split ], [ %52, %50 ], !dbg !160
  %add1 = add nsw i32 %36, %38, !dbg !160
  call void @_sym_write_memory(i64 ptrtoint (i32* @Distribution_idx_0 to i64), i64 4, i8* %53, i1 true), !dbg !161
  store i32 %add1, i32* @Distribution_idx_0, align 4, !dbg !161
  %54 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain3 to i64), i64 4, i1 true), !dbg !162
  %55 = load i32, i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain3, align 4, !dbg !162
  %56 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT14 to i64), i64 4, i1 true), !dbg !163
  %57 = load i32, i32* @brake_acc_nodiv_ctrl_B_local_RT14, align 4, !dbg !163
  %58 = icmp eq i8* null, %54, !dbg !164
  %59 = icmp eq i8* null, %56, !dbg !164
  %60 = and i1 %58, %59, !dbg !164
  br i1 %60, label %entry.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split, !dbg !164

entry.split.split.split.split.split.split.split:  ; preds = %entry.split.split.split.split.split.split
  br i1 %58, label %61, label %64, !dbg !164

61:                                               ; preds = %entry.split.split.split.split.split.split.split
  %62 = zext i32 %55 to i64, !dbg !164
  %63 = call i8* @_sym_build_integer(i64 %62, i8 32), !dbg !164
  br label %64, !dbg !164

64:                                               ; preds = %61, %entry.split.split.split.split.split.split.split
  %65 = phi i8* [ %54, %entry.split.split.split.split.split.split.split ], [ %63, %61 ], !dbg !164
  br i1 %59, label %66, label %69, !dbg !164

66:                                               ; preds = %64
  %67 = zext i32 %57 to i64, !dbg !164
  %68 = call i8* @_sym_build_integer(i64 %67, i8 32), !dbg !164
  br label %69, !dbg !164

69:                                               ; preds = %66, %64
  %70 = phi i8* [ %56, %64 ], [ %68, %66 ], !dbg !164
  %71 = call i8* @_sym_build_add(i8* %65, i8* %70), !dbg !164
  br label %entry.split.split.split.split.split.split.split.split, !dbg !164

entry.split.split.split.split.split.split.split.split: ; preds = %69, %entry.split.split.split.split.split.split
  %72 = phi i8* [ null, %entry.split.split.split.split.split.split ], [ %71, %69 ], !dbg !164
  %add2 = add nsw i32 %55, %57, !dbg !164
  call void @_sym_write_memory(i64 ptrtoint (i32* @Distribution_idx_1 to i64), i64 4, i8* %72, i1 true), !dbg !165
  store i32 %add2, i32* @Distribution_idx_1, align 4, !dbg !165
  %73 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @RT9 to i64), i64 4, i1 true), !dbg !166
  %74 = load i32, i32* @RT9, align 4, !dbg !166
  %75 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @RT10 to i64), i64 4, i1 true), !dbg !167
  %76 = load i32, i32* @RT10, align 4, !dbg !167
  %77 = icmp eq i8* null, %73, !dbg !168
  %78 = icmp eq i8* null, %75, !dbg !168
  %79 = and i1 %77, %78, !dbg !168
  br i1 %79, label %entry.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split, !dbg !168

entry.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split
  br i1 %77, label %80, label %83, !dbg !168

80:                                               ; preds = %entry.split.split.split.split.split.split.split.split.split
  %81 = zext i32 %74 to i64, !dbg !168
  %82 = call i8* @_sym_build_integer(i64 %81, i8 32), !dbg !168
  br label %83, !dbg !168

83:                                               ; preds = %80, %entry.split.split.split.split.split.split.split.split.split
  %84 = phi i8* [ %73, %entry.split.split.split.split.split.split.split.split.split ], [ %82, %80 ], !dbg !168
  br i1 %78, label %85, label %88, !dbg !168

85:                                               ; preds = %83
  %86 = zext i32 %76 to i64, !dbg !168
  %87 = call i8* @_sym_build_integer(i64 %86, i8 32), !dbg !168
  br label %88, !dbg !168

88:                                               ; preds = %85, %83
  %89 = phi i8* [ %75, %83 ], [ %87, %85 ], !dbg !168
  %90 = call i8* @_sym_build_add(i8* %84, i8* %89), !dbg !168
  br label %entry.split.split.split.split.split.split.split.split.split.split, !dbg !168

entry.split.split.split.split.split.split.split.split.split.split: ; preds = %88, %entry.split.split.split.split.split.split.split.split
  %91 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split ], [ %90, %88 ], !dbg !168
  %add3 = add nsw i32 %74, %76, !dbg !168
  call void @_sym_write_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i8* %91, i1 true), !dbg !169
  store i32 %add3, i32* @vkmh, align 4, !dbg !169
  %92 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i1 true), !dbg !170
  %93 = load i32, i32* @vkmh, align 4, !dbg !170
  %94 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @RT11 to i64), i64 4, i1 true), !dbg !171
  %95 = load i32, i32* @RT11, align 4, !dbg !171
  %96 = icmp eq i8* null, %92, !dbg !172
  %97 = icmp eq i8* null, %94, !dbg !172
  %98 = and i1 %96, %97, !dbg !172
  br i1 %98, label %entry.split.split.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split.split.split, !dbg !172

entry.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split
  br i1 %96, label %99, label %102, !dbg !172

99:                                               ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split
  %100 = zext i32 %93 to i64, !dbg !172
  %101 = call i8* @_sym_build_integer(i64 %100, i8 32), !dbg !172
  br label %102, !dbg !172

102:                                              ; preds = %99, %entry.split.split.split.split.split.split.split.split.split.split.split
  %103 = phi i8* [ %92, %entry.split.split.split.split.split.split.split.split.split.split.split ], [ %101, %99 ], !dbg !172
  br i1 %97, label %104, label %107, !dbg !172

104:                                              ; preds = %102
  %105 = zext i32 %95 to i64, !dbg !172
  %106 = call i8* @_sym_build_integer(i64 %105, i8 32), !dbg !172
  br label %107, !dbg !172

107:                                              ; preds = %104, %102
  %108 = phi i8* [ %94, %102 ], [ %106, %104 ], !dbg !172
  %109 = call i8* @_sym_build_add(i8* %103, i8* %108), !dbg !172
  br label %entry.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !172

entry.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %107, %entry.split.split.split.split.split.split.split.split.split.split
  %110 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split.split.split ], [ %109, %107 ], !dbg !172
  %add4 = add nsw i32 %93, %95, !dbg !172
  call void @_sym_write_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i8* %110, i1 true), !dbg !173
  store i32 %add4, i32* @vkmh, align 4, !dbg !173
  %111 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i1 true), !dbg !174
  %112 = load i32, i32* @vkmh, align 4, !dbg !174
  %113 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @RT12 to i64), i64 4, i1 true), !dbg !175
  %114 = load i32, i32* @RT12, align 4, !dbg !175
  %115 = icmp eq i8* null, %111, !dbg !176
  %116 = icmp eq i8* null, %113, !dbg !176
  %117 = and i1 %115, %116, !dbg !176
  br i1 %117, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !176

entry.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split
  br i1 %115, label %118, label %121, !dbg !176

118:                                              ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split
  %119 = zext i32 %112 to i64, !dbg !176
  %120 = call i8* @_sym_build_integer(i64 %119, i8 32), !dbg !176
  br label %121, !dbg !176

121:                                              ; preds = %118, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split
  %122 = phi i8* [ %111, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split ], [ %120, %118 ], !dbg !176
  br i1 %116, label %123, label %126, !dbg !176

123:                                              ; preds = %121
  %124 = zext i32 %114 to i64, !dbg !176
  %125 = call i8* @_sym_build_integer(i64 %124, i8 32), !dbg !176
  br label %126, !dbg !176

126:                                              ; preds = %123, %121
  %127 = phi i8* [ %113, %121 ], [ %125, %123 ], !dbg !176
  %128 = call i8* @_sym_build_add(i8* %122, i8* %127), !dbg !176
  br label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !176

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %126, %entry.split.split.split.split.split.split.split.split.split.split.split.split
  %129 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split.split.split.split.split ], [ %128, %126 ], !dbg !176
  %add5 = add nsw i32 %112, %114, !dbg !176
  call void @_sym_write_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i8* %129, i1 true), !dbg !177
  store i32 %add5, i32* @vkmh, align 4, !dbg !177
  %130 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i1 true), !dbg !178
  %131 = load i32, i32* @vkmh, align 4, !dbg !178
  %132 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_average_rpm_Gain to i64), i64 4, i1 true), !dbg !179
  %133 = load i32, i32* @brake_acc_nodiv_ctrl_P_average_rpm_Gain, align 4, !dbg !179
  %134 = icmp eq i8* null, %130, !dbg !180
  %135 = icmp eq i8* null, %132, !dbg !180
  %136 = and i1 %134, %135, !dbg !180
  br i1 %136, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !180

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  br i1 %134, label %137, label %140, !dbg !180

137:                                              ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  %138 = zext i32 %131 to i64, !dbg !180
  %139 = call i8* @_sym_build_integer(i64 %138, i8 32), !dbg !180
  br label %140, !dbg !180

140:                                              ; preds = %137, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  %141 = phi i8* [ %130, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split ], [ %139, %137 ], !dbg !180
  br i1 %135, label %142, label %145, !dbg !180

142:                                              ; preds = %140
  %143 = zext i32 %133 to i64, !dbg !180
  %144 = call i8* @_sym_build_integer(i64 %143, i8 32), !dbg !180
  br label %145, !dbg !180

145:                                              ; preds = %142, %140
  %146 = phi i8* [ %132, %140 ], [ %144, %142 ], !dbg !180
  %147 = call i8* @_sym_build_add(i8* %141, i8* %146), !dbg !180
  br label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !180

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %145, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  %148 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split ], [ %147, %145 ], !dbg !180
  %add6 = add nsw i32 %131, %133, !dbg !180
  call void @_sym_write_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i8* %148, i1 true), !dbg !181
  store i32 %add6, i32* @vkmh, align 4, !dbg !181
  %149 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i1 true), !dbg !182
  %150 = load i32, i32* @vkmh, align 4, !dbg !182
  %151 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_wgrads_Gain to i64), i64 4, i1 true), !dbg !183
  %152 = load i32, i32* @brake_acc_nodiv_ctrl_P_wgrads_Gain, align 4, !dbg !183
  %153 = icmp eq i8* null, %149, !dbg !184
  %154 = icmp eq i8* null, %151, !dbg !184
  %155 = and i1 %153, %154, !dbg !184
  br i1 %155, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !184

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  br i1 %153, label %156, label %159, !dbg !184

156:                                              ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  %157 = zext i32 %150 to i64, !dbg !184
  %158 = call i8* @_sym_build_integer(i64 %157, i8 32), !dbg !184
  br label %159, !dbg !184

159:                                              ; preds = %156, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  %160 = phi i8* [ %149, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split ], [ %158, %156 ], !dbg !184
  br i1 %154, label %161, label %164, !dbg !184

161:                                              ; preds = %159
  %162 = zext i32 %152 to i64, !dbg !184
  %163 = call i8* @_sym_build_integer(i64 %162, i8 32), !dbg !184
  br label %164, !dbg !184

164:                                              ; preds = %161, %159
  %165 = phi i8* [ %151, %159 ], [ %163, %161 ], !dbg !184
  %166 = call i8* @_sym_build_add(i8* %160, i8* %165), !dbg !184
  br label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !184

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %164, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  %167 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split ], [ %166, %164 ], !dbg !184
  %add7 = add nsw i32 %150, %152, !dbg !184
  call void @_sym_write_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i8* %167, i1 true), !dbg !185
  store i32 %add7, i32* @vkmh, align 4, !dbg !185
  %168 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i1 true), !dbg !186
  %169 = load i32, i32* @vkmh, align 4, !dbg !186
  %170 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_vkmh_Gain to i64), i64 4, i1 true), !dbg !187
  %171 = load i32, i32* @brake_acc_nodiv_ctrl_P_vkmh_Gain, align 4, !dbg !187
  %172 = icmp eq i8* null, %168, !dbg !188
  %173 = icmp eq i8* null, %170, !dbg !188
  %174 = and i1 %172, %173, !dbg !188
  br i1 %174, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !188

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  br i1 %172, label %175, label %178, !dbg !188

175:                                              ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  %176 = zext i32 %169 to i64, !dbg !188
  %177 = call i8* @_sym_build_integer(i64 %176, i8 32), !dbg !188
  br label %178, !dbg !188

178:                                              ; preds = %175, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  %179 = phi i8* [ %168, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split ], [ %177, %175 ], !dbg !188
  br i1 %173, label %180, label %183, !dbg !188

180:                                              ; preds = %178
  %181 = zext i32 %171 to i64, !dbg !188
  %182 = call i8* @_sym_build_integer(i64 %181, i8 32), !dbg !188
  br label %183, !dbg !188

183:                                              ; preds = %180, %178
  %184 = phi i8* [ %170, %178 ], [ %182, %180 ], !dbg !188
  %185 = call i8* @_sym_build_add(i8* %179, i8* %184), !dbg !188
  br label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !188

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %183, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  %186 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split ], [ %185, %183 ], !dbg !188
  %add8 = add nsw i32 %169, %171, !dbg !188
  call void @_sym_write_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i8* %186, i1 true), !dbg !189
  store i32 %add8, i32* @vkmh, align 4, !dbg !189
  call void @_sym_write_memory(i64 ptrtoint (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 9000) to i64), i64 4, i8* null, i1 true), !dbg !190
  store i32 999, i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 9000), align 16, !dbg !190
  %187 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i1 true), !dbg !191
  %188 = load i32, i32* @test_global_condition3, align 4, !dbg !191
  %189 = icmp eq i8* null, %187, !dbg !193
  br i1 %189, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !193

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  %190 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !193
  %191 = call i8* @_sym_build_equal(i8* %187, i8* %190), !dbg !193
  br label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !193

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  %192 = phi i8* [ null, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split ], [ %191, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split ], !dbg !193
  %cmp = icmp eq i32 %188, 1, !dbg !193
  %193 = icmp eq i8* null, %192, !dbg !194
  br i1 %193, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !194

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %192, i1 %cmp, i64 96518208, i32 0, i32 2, i32 347), !dbg !194
  br label %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !194

entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !194

if.then:                                          ; preds = %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 96506000), !dbg !195
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i8* null, i1 true), !dbg !195
  store i32 153, i32* @test_global_var1, align 4, !dbg !195
  br label %if.end, !dbg !196

if.end:                                           ; preds = %if.then, %entry.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 96506080), !dbg !197
  %194 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i1 true), !dbg !197
  %195 = load i32, i32* @test_global_condition4, align 4, !dbg !197
  %196 = icmp eq i8* null, %194, !dbg !199
  br i1 %196, label %if.end.split.split, label %if.end.split, !dbg !199

if.end.split:                                     ; preds = %if.end
  %197 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !199
  %198 = call i8* @_sym_build_equal(i8* %194, i8* %197), !dbg !199
  br label %if.end.split.split, !dbg !199

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %199 = phi i8* [ null, %if.end ], [ %198, %if.end.split ], !dbg !199
  %cmp9 = icmp eq i32 %195, 0, !dbg !199
  %200 = icmp eq i8* null, %199, !dbg !200
  br i1 %200, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !200

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %199, i1 %cmp9, i64 96519136, i32 1, i32 2, i32 348), !dbg !200
  br label %if.end.split.split.split.split, !dbg !200

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp9, label %if.then10, label %if.end11, !dbg !200

if.then10:                                        ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 96506160), !dbg !201
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i8* null, i1 true), !dbg !201
  store i32 153, i32* @test_global_var2, align 4, !dbg !201
  br label %if.end11, !dbg !202

if.end11:                                         ; preds = %if.then10, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 96506240), !dbg !203
  %201 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain0 to i64), i64 4, i1 true), !dbg !203
  %202 = load i32, i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain0, align 4, !dbg !203
  %203 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT14 to i64), i64 4, i1 true), !dbg !204
  %204 = load i32, i32* @brake_acc_nodiv_ctrl_B_local_RT14, align 4, !dbg !204
  %205 = icmp eq i8* null, %201, !dbg !205
  %206 = icmp eq i8* null, %203, !dbg !205
  %207 = and i1 %205, %206, !dbg !205
  br i1 %207, label %if.end11.split.split, label %if.end11.split, !dbg !205

if.end11.split:                                   ; preds = %if.end11
  br i1 %205, label %208, label %211, !dbg !205

208:                                              ; preds = %if.end11.split
  %209 = zext i32 %202 to i64, !dbg !205
  %210 = call i8* @_sym_build_integer(i64 %209, i8 32), !dbg !205
  br label %211, !dbg !205

211:                                              ; preds = %208, %if.end11.split
  %212 = phi i8* [ %201, %if.end11.split ], [ %210, %208 ], !dbg !205
  br i1 %206, label %213, label %216, !dbg !205

213:                                              ; preds = %211
  %214 = zext i32 %204 to i64, !dbg !205
  %215 = call i8* @_sym_build_integer(i64 %214, i8 32), !dbg !205
  br label %216, !dbg !205

216:                                              ; preds = %213, %211
  %217 = phi i8* [ %203, %211 ], [ %215, %213 ], !dbg !205
  %218 = call i8* @_sym_build_add(i8* %212, i8* %217), !dbg !205
  br label %if.end11.split.split, !dbg !205

if.end11.split.split:                             ; preds = %216, %if.end11
  %219 = phi i8* [ null, %if.end11 ], [ %218, %216 ], !dbg !205
  %add12 = add nsw i32 %202, %204, !dbg !205
  call void @_sym_write_memory(i64 ptrtoint (i32* @RT_Buffer0 to i64), i64 4, i8* %219, i1 true), !dbg !206
  store i32 %add12, i32* @RT_Buffer0, align 4, !dbg !206
  %220 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @vkmh to i64), i64 4, i1 true), !dbg !207
  %221 = load i32, i32* @vkmh, align 4, !dbg !207
  call void @_sym_write_memory(i64 ptrtoint (i32* @RT4_Buffer0 to i64), i64 4, i8* %220, i1 true), !dbg !208
  store i32 %221, i32* @RT4_Buffer0, align 4, !dbg !208
  %222 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @Distribution_idx to i64), i64 4, i1 true), !dbg !209
  %223 = load i32, i32* @Distribution_idx, align 4, !dbg !209
  call void @_sym_write_memory(i64 ptrtoint (i32* @RT1_Buffer0 to i64), i64 4, i8* %222, i1 true), !dbg !210
  store i32 %223, i32* @RT1_Buffer0, align 4, !dbg !210
  %224 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @Distribution_idx_0 to i64), i64 4, i1 true), !dbg !211
  %225 = load i32, i32* @Distribution_idx_0, align 4, !dbg !211
  call void @_sym_write_memory(i64 ptrtoint (i32* @RT2_Buffer0 to i64), i64 4, i8* %224, i1 true), !dbg !212
  store i32 %225, i32* @RT2_Buffer0, align 4, !dbg !212
  %226 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @Distribution_idx_1 to i64), i64 4, i1 true), !dbg !213
  %227 = load i32, i32* @Distribution_idx_1, align 4, !dbg !213
  call void @_sym_write_memory(i64 ptrtoint (i32* @RT3_Buffer0 to i64), i64 4, i8* %226, i1 true), !dbg !214
  store i32 %227, i32* @RT3_Buffer0, align 4, !dbg !214
  ret void, !dbg !215
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_RR_Wheel() #0 !dbg !216 {
entry:
  call void @_sym_notify_basic_block(i64 96522816)
  %i = alloca i32, align 4
  %maxnum = alloca i32, align 4
  %mininum = alloca i32, align 4
  %rtb_to_int = alloca i32, align 4
  %rtb_RelationalOperator = alloca i32, align 4
  %rtb_vms = alloca i32, align 4
  %u = alloca i32, align 4
  %positive_UpperSat_local = alloca i32, align 4
  %positive_LowerSat_local = alloca i32, align 4
  %tmp0 = alloca i32, align 4
  %tmp1 = alloca i32, align 4
  %Threshold_10kmh_Threshold_local = alloca i32, align 4
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !217
  %1 = load i32, i32* @cnt2, align 4, !dbg !217
  %2 = icmp eq i8* null, %0, !dbg !217
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !217

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !217
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !217
  br label %entry.split.split, !dbg !217

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !217
  %inc = add nsw i32 %1, 1, !dbg !217
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %5, i1 true), !dbg !217
  store i32 %inc, i32* @cnt2, align 4, !dbg !217
  %6 = ptrtoint i32* %i to i64, !dbg !218
  call void @_sym_write_memory(i64 %6, i64 4, i8* null, i1 true), !dbg !218
  store i32 0, i32* %i, align 4, !dbg !218
  %7 = ptrtoint i32* %i to i64, !dbg !219
  call void @_sym_write_memory(i64 %7, i64 4, i8* null, i1 true), !dbg !219
  store i32 0, i32* %i, align 4, !dbg !219
  br label %for.cond, !dbg !221

for.cond:                                         ; preds = %for.inc.split.split, %entry.split.split
  call void @_sym_notify_basic_block(i64 96524160), !dbg !222
  %8 = ptrtoint i32* %i to i64, !dbg !222
  %9 = call i8* @_sym_read_memory(i64 %8, i64 4, i1 true), !dbg !222
  %10 = load i32, i32* %i, align 4, !dbg !222
  %11 = icmp eq i8* null, %9, !dbg !224
  br i1 %11, label %for.cond.split.split, label %for.cond.split, !dbg !224

for.cond.split:                                   ; preds = %for.cond
  %12 = call i8* @_sym_build_integer(i64 10000, i8 32), !dbg !224
  %13 = call i8* @_sym_build_signed_less_than(i8* %9, i8* %12), !dbg !224
  br label %for.cond.split.split, !dbg !224

for.cond.split.split:                             ; preds = %for.cond.split, %for.cond
  %14 = phi i8* [ null, %for.cond ], [ %13, %for.cond.split ], !dbg !224
  %cmp = icmp slt i32 %10, 10000, !dbg !224
  %15 = icmp eq i8* null, %14, !dbg !225
  br i1 %15, label %for.cond.split.split.split.split, label %for.cond.split.split.split, !dbg !225

for.cond.split.split.split:                       ; preds = %for.cond.split.split
  call void @_sym_push_path_constraint_schedule(i8* %14, i1 %cmp, i64 96537152, i32 2, i32 1, i32 385), !dbg !225
  br label %for.cond.split.split.split.split, !dbg !225

for.cond.split.split.split.split:                 ; preds = %for.cond.split.split.split, %for.cond.split.split
  br i1 %cmp, label %for.body, label %for.end, !dbg !225

for.body:                                         ; preds = %for.cond.split.split.split.split
  call void @_sym_notify_basic_block(i64 96524240), !dbg !226
  %16 = ptrtoint i32* %i to i64, !dbg !226
  %17 = call i8* @_sym_read_memory(i64 %16, i64 4, i1 true), !dbg !226
  %18 = load i32, i32* %i, align 4, !dbg !226
  %19 = icmp eq i8* null, %17, !dbg !229
  br i1 %19, label %for.body.split.split, label %for.body.split, !dbg !229

for.body.split:                                   ; preds = %for.body
  %20 = call i8* @_sym_build_integer(i64 9000, i8 32), !dbg !229
  %21 = call i8* @_sym_build_equal(i8* %17, i8* %20), !dbg !229
  br label %for.body.split.split, !dbg !229

for.body.split.split:                             ; preds = %for.body.split, %for.body
  %22 = phi i8* [ null, %for.body ], [ %21, %for.body.split ], !dbg !229
  %cmp1 = icmp eq i32 %18, 9000, !dbg !229
  %23 = icmp eq i8* null, %22, !dbg !230
  br i1 %23, label %for.body.split.split.split.split, label %for.body.split.split.split, !dbg !230

for.body.split.split.split:                       ; preds = %for.body.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp1, i64 96537632, i32 3, i32 1, i32 386), !dbg !230
  br label %for.body.split.split.split.split, !dbg !230

for.body.split.split.split.split:                 ; preds = %for.body.split.split.split, %for.body.split.split
  br i1 %cmp1, label %if.then, label %if.end, !dbg !230

if.then:                                          ; preds = %for.body.split.split.split.split
  call void @_sym_notify_basic_block(i64 96524320), !dbg !231
  call void @_sym_write_memory(i64 ptrtoint (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 9000) to i64), i64 4, i8* null, i1 true), !dbg !231
  store i32 1, i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 9000), align 16, !dbg !231
  br label %if.end, !dbg !232

if.end:                                           ; preds = %if.then, %for.body.split.split.split.split
  call void @_sym_notify_basic_block(i64 96524400), !dbg !233
  %24 = ptrtoint i32* %i to i64, !dbg !233
  %25 = call i8* @_sym_read_memory(i64 %24, i64 4, i1 true), !dbg !233
  %26 = load i32, i32* %i, align 4, !dbg !233
  %27 = icmp eq i8* null, %25, !dbg !235
  br i1 %27, label %if.end.split.split, label %if.end.split, !dbg !235

if.end.split:                                     ; preds = %if.end
  %28 = call i8* @_sym_build_integer(i64 10001, i8 32), !dbg !235
  %29 = call i8* @_sym_build_equal(i8* %25, i8* %28), !dbg !235
  br label %if.end.split.split, !dbg !235

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %30 = phi i8* [ null, %if.end ], [ %29, %if.end.split ], !dbg !235
  %cmp2 = icmp eq i32 %26, 10001, !dbg !235
  %31 = icmp eq i8* null, %30, !dbg !236
  br i1 %31, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !236

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %30, i1 %cmp2, i64 96538560, i32 4, i32 1, i32 387), !dbg !236
  br label %if.end.split.split.split.split, !dbg !236

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp2, label %if.then3, label %if.end4, !dbg !236

if.then3:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 96524480), !dbg !237
  call void @_sym_write_memory(i64 ptrtoint (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 9000) to i64), i64 4, i8* null, i1 true), !dbg !237
  store i32 1, i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 9000), align 16, !dbg !237
  br label %if.end4, !dbg !238

if.end4:                                          ; preds = %if.then3, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 96524560), !dbg !239
  br label %for.inc, !dbg !239

for.inc:                                          ; preds = %if.end4
  call void @_sym_notify_basic_block(i64 96524640), !dbg !240
  %32 = ptrtoint i32* %i to i64, !dbg !240
  %33 = call i8* @_sym_read_memory(i64 %32, i64 4, i1 true), !dbg !240
  %34 = load i32, i32* %i, align 4, !dbg !240
  %35 = icmp eq i8* null, %33, !dbg !240
  br i1 %35, label %for.inc.split.split, label %for.inc.split, !dbg !240

for.inc.split:                                    ; preds = %for.inc
  %36 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !240
  %37 = call i8* @_sym_build_add(i8* %33, i8* %36), !dbg !240
  br label %for.inc.split.split, !dbg !240

for.inc.split.split:                              ; preds = %for.inc.split, %for.inc
  %38 = phi i8* [ null, %for.inc ], [ %37, %for.inc.split ], !dbg !240
  %inc5 = add nsw i32 %34, 1, !dbg !240
  %39 = ptrtoint i32* %i to i64, !dbg !240
  call void @_sym_write_memory(i64 %39, i64 4, i8* %38, i1 true), !dbg !240
  store i32 %inc5, i32* %i, align 4, !dbg !240
  br label %for.cond, !dbg !241, !llvm.loop !242

for.end:                                          ; preds = %for.cond.split.split.split.split
  call void @_sym_notify_basic_block(i64 96524720), !dbg !245
  %40 = call i8* @_sym_read_memory(i64 ptrtoint (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 9000) to i64), i64 4, i1 true), !dbg !245
  %41 = load i32, i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 9000), align 16, !dbg !245
  %42 = icmp eq i8* null, %40, !dbg !246
  br i1 %42, label %for.end.split.split, label %for.end.split, !dbg !246

for.end.split:                                    ; preds = %for.end
  %43 = call i8* @_sym_build_integer(i64 10, i8 32), !dbg !246
  %44 = call i8* @_sym_build_sub(i8* %40, i8* %43), !dbg !246
  br label %for.end.split.split, !dbg !246

for.end.split.split:                              ; preds = %for.end.split, %for.end
  %45 = phi i8* [ null, %for.end ], [ %44, %for.end.split ], !dbg !246
  %sub = sub nsw i32 %41, 10, !dbg !246
  %46 = ptrtoint i32* %mininum to i64, !dbg !247
  call void @_sym_write_memory(i64 %46, i64 4, i8* %45, i1 true), !dbg !247
  store i32 %sub, i32* %mininum, align 4, !dbg !247
  %47 = call i8* @_sym_read_memory(i64 ptrtoint ([10000 x i32]* @test_global_array to i64), i64 4, i1 true), !dbg !248
  %48 = load i32, i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 0), align 16, !dbg !248
  %49 = icmp eq i8* null, %47, !dbg !249
  br i1 %49, label %for.end.split.split.split.split, label %for.end.split.split.split, !dbg !249

for.end.split.split.split:                        ; preds = %for.end.split.split
  %50 = call i8* @_sym_build_integer(i64 10, i8 32), !dbg !249
  %51 = call i8* @_sym_build_add(i8* %47, i8* %50), !dbg !249
  br label %for.end.split.split.split.split, !dbg !249

for.end.split.split.split.split:                  ; preds = %for.end.split.split.split, %for.end.split.split
  %52 = phi i8* [ null, %for.end.split.split ], [ %51, %for.end.split.split.split ], !dbg !249
  %add = add nsw i32 %48, 10, !dbg !249
  %53 = ptrtoint i32* %maxnum to i64, !dbg !250
  call void @_sym_write_memory(i64 %53, i64 4, i8* %52, i1 true), !dbg !250
  store i32 %add, i32* %maxnum, align 4, !dbg !250
  %54 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_RT_X0 to i64), i64 4, i1 true), !dbg !251
  %55 = load i32, i32* @brake_acc_nodiv_ctrl_P_RT_X0, align 4, !dbg !251
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT_h to i64), i64 4, i8* %54, i1 true), !dbg !252
  store i32 %55, i32* @brake_acc_nodiv_ctrl_B_local_RT_h, align 4, !dbg !252
  %56 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_RT4_X0 to i64), i64 4, i1 true), !dbg !253
  %57 = load i32, i32* @brake_acc_nodiv_ctrl_P_RT4_X0, align 4, !dbg !253
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT4 to i64), i64 4, i8* %56, i1 true), !dbg !254
  store i32 %57, i32* @brake_acc_nodiv_ctrl_B_local_RT4, align 4, !dbg !254
  %58 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_RT1_X0 to i64), i64 4, i1 true), !dbg !255
  %59 = load i32, i32* @brake_acc_nodiv_ctrl_P_RT1_X0, align 4, !dbg !255
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT1 to i64), i64 4, i8* %58, i1 true), !dbg !256
  store i32 %59, i32* @brake_acc_nodiv_ctrl_B_local_RT1, align 4, !dbg !256
  %60 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_RT2_X0 to i64), i64 4, i1 true), !dbg !257
  %61 = load i32, i32* @brake_acc_nodiv_ctrl_P_RT2_X0, align 4, !dbg !257
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT2 to i64), i64 4, i8* %60, i1 true), !dbg !258
  store i32 %61, i32* @brake_acc_nodiv_ctrl_B_local_RT2, align 4, !dbg !258
  %62 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_P_RT3_X0 to i64), i64 4, i1 true), !dbg !259
  %63 = load i32, i32* @brake_acc_nodiv_ctrl_P_RT3_X0, align 4, !dbg !259
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT3 to i64), i64 4, i8* %62, i1 true), !dbg !260
  store i32 %63, i32* @brake_acc_nodiv_ctrl_B_local_RT3, align 4, !dbg !260
  %64 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @RT_Buffer0 to i64), i64 4, i1 true), !dbg !261
  %65 = load i32, i32* @RT_Buffer0, align 4, !dbg !261
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT_h to i64), i64 4, i8* %64, i1 true), !dbg !262
  store i32 %65, i32* @brake_acc_nodiv_ctrl_B_local_RT_h, align 4, !dbg !262
  %66 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @RT4_Buffer0 to i64), i64 4, i1 true), !dbg !263
  %67 = load i32, i32* @RT4_Buffer0, align 4, !dbg !263
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT4 to i64), i64 4, i8* %66, i1 true), !dbg !264
  store i32 %67, i32* @brake_acc_nodiv_ctrl_B_local_RT4, align 4, !dbg !264
  %68 = ptrtoint i32* %rtb_to_int to i64, !dbg !265
  call void @_sym_write_memory(i64 %68, i64 4, i8* null, i1 true), !dbg !265
  store i32 10, i32* %rtb_to_int, align 4, !dbg !265
  %69 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT4 to i64), i64 4, i1 true), !dbg !266
  %70 = load i32, i32* @brake_acc_nodiv_ctrl_B_local_RT4, align 4, !dbg !266
  %71 = icmp eq i8* null, %69, !dbg !267
  %72 = and i1 true, %71, !dbg !267
  br i1 %72, label %for.end.split.split.split.split.split.split, label %for.end.split.split.split.split.split, !dbg !267

for.end.split.split.split.split.split:            ; preds = %for.end.split.split.split.split
  %73 = call i8* @_sym_build_integer(i64 10, i8 32), !dbg !267
  %74 = call i8* @_sym_build_add(i8* %73, i8* %69), !dbg !267
  br label %for.end.split.split.split.split.split.split, !dbg !267

for.end.split.split.split.split.split.split:      ; preds = %for.end.split.split.split.split.split, %for.end.split.split.split.split
  %75 = phi i8* [ null, %for.end.split.split.split.split ], [ %74, %for.end.split.split.split.split.split ], !dbg !267
  %add6 = add nsw i32 10, %70, !dbg !267
  %76 = ptrtoint i32* %rtb_vms to i64, !dbg !268
  call void @_sym_write_memory(i64 %76, i64 4, i8* %75, i1 true), !dbg !268
  store i32 %add6, i32* %rtb_vms, align 4, !dbg !268
  %77 = ptrtoint i32* %rtb_vms to i64, !dbg !269
  %78 = call i8* @_sym_read_memory(i64 %77, i64 4, i1 true), !dbg !269
  %79 = load i32, i32* %rtb_vms, align 4, !dbg !269
  %80 = icmp eq i8* null, %78, !dbg !270
  br i1 %80, label %for.end.split.split.split.split.split.split.split.split, label %for.end.split.split.split.split.split.split.split, !dbg !270

for.end.split.split.split.split.split.split.split: ; preds = %for.end.split.split.split.split.split.split
  %81 = call i8* @_sym_build_integer(i64 10, i8 32), !dbg !270
  %82 = call i8* @_sym_build_add(i8* %78, i8* %81), !dbg !270
  br label %for.end.split.split.split.split.split.split.split.split, !dbg !270

for.end.split.split.split.split.split.split.split.split: ; preds = %for.end.split.split.split.split.split.split.split, %for.end.split.split.split.split.split.split
  %83 = phi i8* [ null, %for.end.split.split.split.split.split.split ], [ %82, %for.end.split.split.split.split.split.split.split ], !dbg !270
  %add7 = add nsw i32 %79, 10, !dbg !270
  %84 = ptrtoint i32* %u to i64, !dbg !271
  call void @_sym_write_memory(i64 %84, i64 4, i8* %83, i1 true), !dbg !271
  store i32 %add7, i32* %u, align 4, !dbg !271
  %85 = ptrtoint i32* %u to i64, !dbg !272
  %86 = call i8* @_sym_read_memory(i64 %85, i64 4, i1 true), !dbg !272
  %87 = load i32, i32* %u, align 4, !dbg !272
  %88 = ptrtoint i32* %rtb_to_int to i64, !dbg !273
  %89 = call i8* @_sym_read_memory(i64 %88, i64 4, i1 true), !dbg !273
  %90 = load i32, i32* %rtb_to_int, align 4, !dbg !273
  %91 = icmp eq i8* null, %86, !dbg !274
  %92 = icmp eq i8* null, %89, !dbg !274
  %93 = and i1 %91, %92, !dbg !274
  br i1 %93, label %for.end.split.split.split.split.split.split.split.split.split.split, label %for.end.split.split.split.split.split.split.split.split.split, !dbg !274

for.end.split.split.split.split.split.split.split.split.split: ; preds = %for.end.split.split.split.split.split.split.split.split
  br i1 %91, label %94, label %97, !dbg !274

94:                                               ; preds = %for.end.split.split.split.split.split.split.split.split.split
  %95 = zext i32 %87 to i64, !dbg !274
  %96 = call i8* @_sym_build_integer(i64 %95, i8 32), !dbg !274
  br label %97, !dbg !274

97:                                               ; preds = %94, %for.end.split.split.split.split.split.split.split.split.split
  %98 = phi i8* [ %86, %for.end.split.split.split.split.split.split.split.split.split ], [ %96, %94 ], !dbg !274
  br i1 %92, label %99, label %102, !dbg !274

99:                                               ; preds = %97
  %100 = zext i32 %90 to i64, !dbg !274
  %101 = call i8* @_sym_build_integer(i64 %100, i8 32), !dbg !274
  br label %102, !dbg !274

102:                                              ; preds = %99, %97
  %103 = phi i8* [ %89, %97 ], [ %101, %99 ], !dbg !274
  %104 = call i8* @_sym_build_add(i8* %98, i8* %103), !dbg !274
  br label %for.end.split.split.split.split.split.split.split.split.split.split, !dbg !274

for.end.split.split.split.split.split.split.split.split.split.split: ; preds = %102, %for.end.split.split.split.split.split.split.split.split
  %105 = phi i8* [ null, %for.end.split.split.split.split.split.split.split.split ], [ %104, %102 ], !dbg !274
  %add8 = add nsw i32 %87, %90, !dbg !274
  %106 = ptrtoint i32* %u to i64, !dbg !275
  call void @_sym_write_memory(i64 %106, i64 4, i8* %105, i1 true), !dbg !275
  store i32 %add8, i32* %u, align 4, !dbg !275
  %107 = ptrtoint i32* %positive_UpperSat_local to i64, !dbg !276
  call void @_sym_write_memory(i64 %107, i64 4, i8* null, i1 true), !dbg !276
  store i32 100, i32* %positive_UpperSat_local, align 4, !dbg !276
  %108 = ptrtoint i32* %u to i64, !dbg !277
  %109 = call i8* @_sym_read_memory(i64 %108, i64 4, i1 true), !dbg !277
  %110 = load i32, i32* %u, align 4, !dbg !277
  %111 = ptrtoint i32* %positive_UpperSat_local to i64, !dbg !279
  %112 = call i8* @_sym_read_memory(i64 %111, i64 4, i1 true), !dbg !279
  %113 = load i32, i32* %positive_UpperSat_local, align 4, !dbg !279
  %114 = icmp eq i8* null, %109, !dbg !280
  %115 = icmp eq i8* null, %112, !dbg !280
  %116 = and i1 %114, %115, !dbg !280
  br i1 %116, label %for.end.split.split.split.split.split.split.split.split.split.split.split.split, label %for.end.split.split.split.split.split.split.split.split.split.split.split, !dbg !280

for.end.split.split.split.split.split.split.split.split.split.split.split: ; preds = %for.end.split.split.split.split.split.split.split.split.split.split
  br i1 %114, label %117, label %120, !dbg !280

117:                                              ; preds = %for.end.split.split.split.split.split.split.split.split.split.split.split
  %118 = zext i32 %110 to i64, !dbg !280
  %119 = call i8* @_sym_build_integer(i64 %118, i8 32), !dbg !280
  br label %120, !dbg !280

120:                                              ; preds = %117, %for.end.split.split.split.split.split.split.split.split.split.split.split
  %121 = phi i8* [ %109, %for.end.split.split.split.split.split.split.split.split.split.split.split ], [ %119, %117 ], !dbg !280
  br i1 %115, label %122, label %125, !dbg !280

122:                                              ; preds = %120
  %123 = zext i32 %113 to i64, !dbg !280
  %124 = call i8* @_sym_build_integer(i64 %123, i8 32), !dbg !280
  br label %125, !dbg !280

125:                                              ; preds = %122, %120
  %126 = phi i8* [ %112, %120 ], [ %124, %122 ], !dbg !280
  %127 = call i8* @_sym_build_signed_greater_equal(i8* %121, i8* %126), !dbg !280
  br label %for.end.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !280

for.end.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %125, %for.end.split.split.split.split.split.split.split.split.split.split
  %128 = phi i8* [ null, %for.end.split.split.split.split.split.split.split.split.split.split ], [ %127, %125 ], !dbg !280
  %cmp9 = icmp sge i32 %110, %113, !dbg !280
  %129 = icmp eq i8* null, %128, !dbg !281
  br i1 %129, label %for.end.split.split.split.split.split.split.split.split.split.split.split.split.split.split, label %for.end.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !281

for.end.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %for.end.split.split.split.split.split.split.split.split.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %128, i1 %cmp9, i64 96547936, i32 5, i32 1, i32 424), !dbg !281
  br label %for.end.split.split.split.split.split.split.split.split.split.split.split.split.split.split, !dbg !281

for.end.split.split.split.split.split.split.split.split.split.split.split.split.split.split: ; preds = %for.end.split.split.split.split.split.split.split.split.split.split.split.split.split, %for.end.split.split.split.split.split.split.split.split.split.split.split.split
  br i1 %cmp9, label %if.then10, label %if.else, !dbg !281

if.then10:                                        ; preds = %for.end.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 96524800), !dbg !282
  %130 = ptrtoint i32* %u to i64, !dbg !282
  call void @_sym_write_memory(i64 %130, i64 4, i8* null, i1 true), !dbg !282
  store i32 100, i32* %u, align 4, !dbg !282
  br label %if.end14, !dbg !284

if.else:                                          ; preds = %for.end.split.split.split.split.split.split.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 96524880), !dbg !285
  %131 = ptrtoint i32* %positive_LowerSat_local to i64, !dbg !285
  call void @_sym_write_memory(i64 %131, i64 4, i8* null, i1 true), !dbg !285
  store i32 5, i32* %positive_LowerSat_local, align 4, !dbg !285
  %132 = ptrtoint i32* %u to i64, !dbg !287
  %133 = call i8* @_sym_read_memory(i64 %132, i64 4, i1 true), !dbg !287
  %134 = load i32, i32* %u, align 4, !dbg !287
  %135 = ptrtoint i32* %positive_LowerSat_local to i64, !dbg !289
  %136 = call i8* @_sym_read_memory(i64 %135, i64 4, i1 true), !dbg !289
  %137 = load i32, i32* %positive_LowerSat_local, align 4, !dbg !289
  %138 = icmp eq i8* null, %133, !dbg !290
  %139 = icmp eq i8* null, %136, !dbg !290
  %140 = and i1 %138, %139, !dbg !290
  br i1 %140, label %if.else.split.split, label %if.else.split, !dbg !290

if.else.split:                                    ; preds = %if.else
  br i1 %138, label %141, label %144, !dbg !290

141:                                              ; preds = %if.else.split
  %142 = zext i32 %134 to i64, !dbg !290
  %143 = call i8* @_sym_build_integer(i64 %142, i8 32), !dbg !290
  br label %144, !dbg !290

144:                                              ; preds = %141, %if.else.split
  %145 = phi i8* [ %133, %if.else.split ], [ %143, %141 ], !dbg !290
  br i1 %139, label %146, label %149, !dbg !290

146:                                              ; preds = %144
  %147 = zext i32 %137 to i64, !dbg !290
  %148 = call i8* @_sym_build_integer(i64 %147, i8 32), !dbg !290
  br label %149, !dbg !290

149:                                              ; preds = %146, %144
  %150 = phi i8* [ %136, %144 ], [ %148, %146 ], !dbg !290
  %151 = call i8* @_sym_build_signed_less_equal(i8* %145, i8* %150), !dbg !290
  br label %if.else.split.split, !dbg !290

if.else.split.split:                              ; preds = %149, %if.else
  %152 = phi i8* [ null, %if.else ], [ %151, %149 ], !dbg !290
  %cmp11 = icmp sle i32 %134, %137, !dbg !290
  %153 = icmp eq i8* null, %152, !dbg !291
  br i1 %153, label %if.else.split.split.split.split, label %if.else.split.split.split, !dbg !291

if.else.split.split.split:                        ; preds = %if.else.split.split
  call void @_sym_push_path_constraint_schedule(i8* %152, i1 %cmp11, i64 96549536, i32 6, i32 1, i32 428), !dbg !291
  br label %if.else.split.split.split.split, !dbg !291

if.else.split.split.split.split:                  ; preds = %if.else.split.split.split, %if.else.split.split
  br i1 %cmp11, label %if.then12, label %if.end13, !dbg !291

if.then12:                                        ; preds = %if.else.split.split.split.split
  call void @_sym_notify_basic_block(i64 96524960), !dbg !292
  %154 = ptrtoint i32* %u to i64, !dbg !292
  call void @_sym_write_memory(i64 %154, i64 4, i8* null, i1 true), !dbg !292
  store i32 5, i32* %u, align 4, !dbg !292
  br label %if.end13, !dbg !294

if.end13:                                         ; preds = %if.then12, %if.else.split.split.split.split
  call void @_sym_notify_basic_block(i64 96525040)
  br label %if.end14

if.end14:                                         ; preds = %if.end13, %if.then10
  call void @_sym_notify_basic_block(i64 96525120), !dbg !295
  %155 = ptrtoint i32* %tmp0 to i64, !dbg !295
  call void @_sym_write_memory(i64 %155, i64 4, i8* null, i1 true), !dbg !295
  store i32 10, i32* %tmp0, align 4, !dbg !295
  %156 = ptrtoint i32* %rtb_vms to i64, !dbg !296
  %157 = call i8* @_sym_read_memory(i64 %156, i64 4, i1 true), !dbg !296
  %158 = load i32, i32* %rtb_vms, align 4, !dbg !296
  %159 = icmp eq i8* null, %157, !dbg !297
  %160 = and i1 true, %159, !dbg !297
  br i1 %160, label %if.end14.split.split, label %if.end14.split, !dbg !297

if.end14.split:                                   ; preds = %if.end14
  %161 = call i8* @_sym_build_integer(i64 10, i8 32), !dbg !297
  %162 = call i8* @_sym_build_add(i8* %161, i8* %157), !dbg !297
  br label %if.end14.split.split, !dbg !297

if.end14.split.split:                             ; preds = %if.end14.split, %if.end14
  %163 = phi i8* [ null, %if.end14 ], [ %162, %if.end14.split ], !dbg !297
  %add15 = add nsw i32 10, %158, !dbg !297
  %164 = ptrtoint i32* %tmp1 to i64, !dbg !298
  call void @_sym_write_memory(i64 %164, i64 4, i8* %163, i1 true), !dbg !298
  store i32 %add15, i32* %tmp1, align 4, !dbg !298
  %165 = ptrtoint i32* %tmp0 to i64, !dbg !299
  %166 = call i8* @_sym_read_memory(i64 %165, i64 4, i1 true), !dbg !299
  %167 = load i32, i32* %tmp0, align 4, !dbg !299
  %168 = ptrtoint i32* %tmp1 to i64, !dbg !301
  %169 = call i8* @_sym_read_memory(i64 %168, i64 4, i1 true), !dbg !301
  %170 = load i32, i32* %tmp1, align 4, !dbg !301
  %171 = icmp eq i8* null, %166, !dbg !302
  %172 = icmp eq i8* null, %169, !dbg !302
  %173 = and i1 %171, %172, !dbg !302
  br i1 %173, label %if.end14.split.split.split.split, label %if.end14.split.split.split, !dbg !302

if.end14.split.split.split:                       ; preds = %if.end14.split.split
  br i1 %171, label %174, label %177, !dbg !302

174:                                              ; preds = %if.end14.split.split.split
  %175 = zext i32 %167 to i64, !dbg !302
  %176 = call i8* @_sym_build_integer(i64 %175, i8 32), !dbg !302
  br label %177, !dbg !302

177:                                              ; preds = %174, %if.end14.split.split.split
  %178 = phi i8* [ %166, %if.end14.split.split.split ], [ %176, %174 ], !dbg !302
  br i1 %172, label %179, label %182, !dbg !302

179:                                              ; preds = %177
  %180 = zext i32 %170 to i64, !dbg !302
  %181 = call i8* @_sym_build_integer(i64 %180, i8 32), !dbg !302
  br label %182, !dbg !302

182:                                              ; preds = %179, %177
  %183 = phi i8* [ %169, %177 ], [ %181, %179 ], !dbg !302
  %184 = call i8* @_sym_build_signed_greater_than(i8* %178, i8* %183), !dbg !302
  br label %if.end14.split.split.split.split, !dbg !302

if.end14.split.split.split.split:                 ; preds = %182, %if.end14.split.split
  %185 = phi i8* [ null, %if.end14.split.split ], [ %184, %182 ], !dbg !302
  %cmp16 = icmp sgt i32 %167, %170, !dbg !302
  %186 = icmp eq i8* null, %185, !dbg !303
  br i1 %186, label %if.end14.split.split.split.split.split.split, label %if.end14.split.split.split.split.split, !dbg !303

if.end14.split.split.split.split.split:           ; preds = %if.end14.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %185, i1 %cmp16, i64 96552112, i32 7, i32 1, i32 442), !dbg !303
  br label %if.end14.split.split.split.split.split.split, !dbg !303

if.end14.split.split.split.split.split.split:     ; preds = %if.end14.split.split.split.split.split, %if.end14.split.split.split.split
  br i1 %cmp16, label %if.then17, label %if.else18, !dbg !303

if.then17:                                        ; preds = %if.end14.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 96525200), !dbg !304
  %187 = ptrtoint i32* %rtb_RelationalOperator to i64, !dbg !304
  call void @_sym_write_memory(i64 %187, i64 4, i8* null, i1 true), !dbg !304
  store i32 1, i32* %rtb_RelationalOperator, align 4, !dbg !304
  br label %if.end19, !dbg !306

if.else18:                                        ; preds = %if.end14.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 96525280), !dbg !307
  %188 = ptrtoint i32* %rtb_RelationalOperator to i64, !dbg !307
  call void @_sym_write_memory(i64 %188, i64 4, i8* null, i1 true), !dbg !307
  store i32 0, i32* %rtb_RelationalOperator, align 4, !dbg !307
  br label %if.end19

if.end19:                                         ; preds = %if.else18, %if.then17
  call void @_sym_notify_basic_block(i64 96525360), !dbg !309
  %189 = ptrtoint i32* %Threshold_10kmh_Threshold_local to i64, !dbg !309
  call void @_sym_write_memory(i64 %189, i64 4, i8* null, i1 true), !dbg !309
  store i32 100, i32* %Threshold_10kmh_Threshold_local, align 4, !dbg !309
  %190 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT4 to i64), i64 4, i1 true), !dbg !310
  %191 = load i32, i32* @brake_acc_nodiv_ctrl_B_local_RT4, align 4, !dbg !310
  %192 = ptrtoint i32* %Threshold_10kmh_Threshold_local to i64, !dbg !312
  %193 = call i8* @_sym_read_memory(i64 %192, i64 4, i1 true), !dbg !312
  %194 = load i32, i32* %Threshold_10kmh_Threshold_local, align 4, !dbg !312
  %195 = icmp eq i8* null, %190, !dbg !313
  %196 = icmp eq i8* null, %193, !dbg !313
  %197 = and i1 %195, %196, !dbg !313
  br i1 %197, label %if.end19.split.split, label %if.end19.split, !dbg !313

if.end19.split:                                   ; preds = %if.end19
  br i1 %195, label %198, label %201, !dbg !313

198:                                              ; preds = %if.end19.split
  %199 = zext i32 %191 to i64, !dbg !313
  %200 = call i8* @_sym_build_integer(i64 %199, i8 32), !dbg !313
  br label %201, !dbg !313

201:                                              ; preds = %198, %if.end19.split
  %202 = phi i8* [ %190, %if.end19.split ], [ %200, %198 ], !dbg !313
  br i1 %196, label %203, label %206, !dbg !313

203:                                              ; preds = %201
  %204 = zext i32 %194 to i64, !dbg !313
  %205 = call i8* @_sym_build_integer(i64 %204, i8 32), !dbg !313
  br label %206, !dbg !313

206:                                              ; preds = %203, %201
  %207 = phi i8* [ %193, %201 ], [ %205, %203 ], !dbg !313
  %208 = call i8* @_sym_build_signed_greater_equal(i8* %202, i8* %207), !dbg !313
  br label %if.end19.split.split, !dbg !313

if.end19.split.split:                             ; preds = %206, %if.end19
  %209 = phi i8* [ null, %if.end19 ], [ %208, %206 ], !dbg !313
  %cmp20 = icmp sge i32 %191, %194, !dbg !313
  %210 = icmp eq i8* null, %209, !dbg !314
  br i1 %210, label %if.end19.split.split.split.split, label %if.end19.split.split.split, !dbg !314

if.end19.split.split.split:                       ; preds = %if.end19.split.split
  call void @_sym_push_path_constraint_schedule(i8* %209, i1 %cmp20, i64 96461872, i32 8, i32 1, i32 450), !dbg !314
  br label %if.end19.split.split.split.split, !dbg !314

if.end19.split.split.split.split:                 ; preds = %if.end19.split.split.split, %if.end19.split.split
  br i1 %cmp20, label %if.then21, label %if.else25, !dbg !314

if.then21:                                        ; preds = %if.end19.split.split.split.split
  call void @_sym_notify_basic_block(i64 96525440), !dbg !315
  %211 = ptrtoint i32* %rtb_RelationalOperator to i64, !dbg !315
  %212 = call i8* @_sym_read_memory(i64 %211, i64 4, i1 true), !dbg !315
  %213 = load i32, i32* %rtb_RelationalOperator, align 4, !dbg !315
  %214 = icmp eq i8* null, %212, !dbg !315
  br i1 %214, label %if.then21.split.split, label %if.then21.split, !dbg !315

if.then21.split:                                  ; preds = %if.then21
  %215 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !315
  %216 = call i8* @_sym_build_not_equal(i8* %212, i8* %215), !dbg !315
  br label %if.then21.split.split, !dbg !315

if.then21.split.split:                            ; preds = %if.then21.split, %if.then21
  %217 = phi i8* [ null, %if.then21 ], [ %216, %if.then21.split ], !dbg !315
  %tobool = icmp ne i32 %213, 0, !dbg !315
  %218 = icmp eq i8* null, %217, !dbg !318
  br i1 %218, label %if.then21.split.split.split.split, label %if.then21.split.split.split, !dbg !318

if.then21.split.split.split:                      ; preds = %if.then21.split.split
  call void @_sym_push_path_constraint_schedule(i8* %217, i1 %tobool, i64 96462400, i32 9, i32 1, i32 456), !dbg !318
  br label %if.then21.split.split.split.split, !dbg !318

if.then21.split.split.split.split:                ; preds = %if.then21.split.split.split, %if.then21.split.split
  br i1 %tobool, label %if.then22, label %if.else23, !dbg !318

if.then22:                                        ; preds = %if.then21.split.split.split.split
  call void @_sym_notify_basic_block(i64 96525520), !dbg !319
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_ABS_RR_Wheel_Threshold_10kmh to i64), i64 4, i8* null, i1 true), !dbg !319
  store i32 8, i32* @brake_acc_nodiv_ctrl_B_local_ABS_RR_Wheel_Threshold_10kmh, align 4, !dbg !319
  br label %if.end24, !dbg !321

if.else23:                                        ; preds = %if.then21.split.split.split.split
  call void @_sym_notify_basic_block(i64 96525600), !dbg !322
  %219 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT_h to i64), i64 4, i1 true), !dbg !322
  %220 = load i32, i32* @brake_acc_nodiv_ctrl_B_local_RT_h, align 4, !dbg !322
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_ABS_RR_Wheel_Threshold_10kmh to i64), i64 4, i8* %219, i1 true), !dbg !324
  store i32 %220, i32* @brake_acc_nodiv_ctrl_B_local_ABS_RR_Wheel_Threshold_10kmh, align 4, !dbg !324
  br label %if.end24

if.end24:                                         ; preds = %if.else23, %if.then22
  call void @_sym_notify_basic_block(i64 96525680), !dbg !325
  br label %if.end26, !dbg !325

if.else25:                                        ; preds = %if.end19.split.split.split.split
  call void @_sym_notify_basic_block(i64 96525760), !dbg !326
  %221 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT_h to i64), i64 4, i1 true), !dbg !326
  %222 = load i32, i32* @brake_acc_nodiv_ctrl_B_local_RT_h, align 4, !dbg !326
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_ABS_RR_Wheel_Threshold_10kmh to i64), i64 4, i8* %221, i1 true), !dbg !328
  store i32 %222, i32* @brake_acc_nodiv_ctrl_B_local_ABS_RR_Wheel_Threshold_10kmh, align 4, !dbg !328
  br label %if.end26

if.end26:                                         ; preds = %if.else25, %if.end24
  call void @_sym_notify_basic_block(i64 96525840), !dbg !329
  %223 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @RT1_Buffer0 to i64), i64 4, i1 true), !dbg !329
  %224 = load i32, i32* @RT1_Buffer0, align 4, !dbg !329
  call void @_sym_write_memory(i64 ptrtoint (i32* @brake_acc_nodiv_ctrl_B_local_RT1 to i64), i64 4, i8* %223, i1 true), !dbg !330
  store i32 %224, i32* @brake_acc_nodiv_ctrl_B_local_RT1, align 4, !dbg !330
  %225 = ptrtoint i32* %rtb_to_int to i64, !dbg !331
  %226 = call i8* @_sym_read_memory(i64 %225, i64 4, i1 true), !dbg !331
  %227 = load i32, i32* %rtb_to_int, align 4, !dbg !331
  call void @_sym_write_memory(i64 ptrtoint (i32* @RT9 to i64), i64 4, i8* %226, i1 true), !dbg !332
  store i32 %227, i32* @RT9, align 4, !dbg !332
  ret void, !dbg !333
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !334 {
entry:
  call void @_sym_notify_basic_block(i64 96534352), !dbg !335
  ret void, !dbg !335
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @main_isr() #0 !dbg !336 {
entry:
  call void @_sym_notify_basic_block(i64 96450640)
  %reader1.i = alloca i32, align 4
  %reader2.i = alloca i32, align 4
  %reader3.i = alloca i32, align 4
  %reader4.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i8* null, i1 true), !dbg !337
  store i32 1, i32* @test_global_condition1, align 4, !dbg !337
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i8* null, i1 true), !dbg !338
  store i32 1, i32* @test_global_condition2, align 4, !dbg !338
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i8* null, i1 true), !dbg !339
  store i32 1, i32* @test_global_condition3, align 4, !dbg !339
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i8* null, i1 true), !dbg !340
  store i32 1, i32* @test_global_condition4, align 4, !dbg !340
  %0 = bitcast i32* %reader1.i to i8*, !dbg !341
  %1 = bitcast i32* %reader2.i to i8*, !dbg !341
  %2 = bitcast i32* %reader3.i to i8*, !dbg !341
  %3 = bitcast i32* %reader4.i to i8*, !dbg !341
  %4 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i1 true), !dbg !343
  %5 = load i32, i32* @test_global_condition1, align 4, !dbg !343
  %6 = icmp eq i8* null, %4, !dbg !344
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !344

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !344
  %8 = call i8* @_sym_build_equal(i8* %4, i8* %7), !dbg !344
  br label %entry.split.split, !dbg !344

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !344
  %cmp.i = icmp eq i32 %5, 1, !dbg !344
  %10 = icmp eq i8* null, %9, !dbg !345
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !345

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %cmp.i, i64 96648416, i32 10, i32 0, i32 283), !dbg !345
  br label %entry.split.split.split.split, !dbg !345

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !345

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 96662192), !dbg !346
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !346
  %12 = load i32, i32* @test_global_var1, align 4, !dbg !346
  %13 = ptrtoint i32* %reader1.i to i64, !dbg !347
  call void @_sym_write_memory(i64 %13, i64 4, i8* %11, i1 true), !dbg !347
  store i32 %12, i32* %reader1.i, align 4, !dbg !347
  br label %if.end.i, !dbg !348

if.end.i:                                         ; preds = %if.then.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 96660352), !dbg !349
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i1 true), !dbg !349
  %15 = load i32, i32* @test_global_condition2, align 4, !dbg !349
  %16 = icmp eq i8* null, %14, !dbg !350
  br i1 %16, label %if.end.i.split.split, label %if.end.i.split, !dbg !350

if.end.i.split:                                   ; preds = %if.end.i
  %17 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !350
  %18 = call i8* @_sym_build_equal(i8* %14, i8* %17), !dbg !350
  br label %if.end.i.split.split, !dbg !350

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %19 = phi i8* [ null, %if.end.i ], [ %18, %if.end.i.split ], !dbg !350
  %cmp1.i = icmp eq i32 %15, 1, !dbg !350
  %20 = icmp eq i8* null, %19, !dbg !351
  br i1 %20, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !351

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %19, i1 %cmp1.i, i64 96660864, i32 11, i32 0, i32 284), !dbg !351
  br label %if.end.i.split.split.split.split, !dbg !351

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %JudgeCondi.exit, !dbg !351

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 96661696), !dbg !352
  %21 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !352
  %22 = load i32, i32* @test_global_var1, align 4, !dbg !352
  %23 = ptrtoint i32* %reader2.i to i64, !dbg !353
  call void @_sym_write_memory(i64 %23, i64 4, i8* %21, i1 true), !dbg !353
  store i32 %22, i32* %reader2.i, align 4, !dbg !353
  br label %JudgeCondi.exit, !dbg !354

JudgeCondi.exit:                                  ; preds = %if.then2.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 96663472), !dbg !355
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !355
  %25 = load i32, i32* @test_global_var2, align 4, !dbg !355
  %26 = ptrtoint i32* %reader3.i to i64, !dbg !356
  call void @_sym_write_memory(i64 %26, i64 4, i8* %24, i1 true), !dbg !356
  store i32 %25, i32* %reader3.i, align 4, !dbg !356
  %27 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !357
  %28 = load i32, i32* @test_global_var2, align 4, !dbg !357
  %29 = ptrtoint i32* %reader4.i to i64, !dbg !358
  call void @_sym_write_memory(i64 %29, i64 4, i8* %27, i1 true), !dbg !358
  store i32 %28, i32* %reader4.i, align 4, !dbg !358
  %30 = bitcast i32* %reader1.i to i8*, !dbg !359
  %31 = bitcast i32* %reader2.i to i8*, !dbg !359
  %32 = bitcast i32* %reader3.i to i8*, !dbg !359
  %33 = bitcast i32* %reader4.i to i8*, !dbg !359
  ret void, !dbg !360
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !361 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 1, i32* @test_global_condition1, align 4, !dbg !364
  store i32 1, i32* @test_global_condition2, align 4, !dbg !365
  store i32 1, i32* @test_global_condition3, align 4, !dbg !366
  store i32 1, i32* @test_global_condition4, align 4, !dbg !367
  call void @JudgeCondi(), !dbg !368
  ret i32 0, !dbg !369
}

declare void @_sym_initialize()

define internal void @__sym_ctor() {
  call void @_sym_initialize()
  ret void
}

; Function Attrs: argmemonly nofree nosync nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: argmemonly nofree nosync nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #2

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
  store i32 100, i32* @brake_acc_nodiv_ctrl_B_local_ABS_FL_Wheel_Threshold_10kmh, align 4
  store i32 100, i32* @brake_acc_nodiv_ctrl_B_local_ABS_RL_Wheel_Threshold_10kmh, align 4
  store i32 100, i32* @brake_acc_nodiv_ctrl_B_local_ABS_RR_Wheel_Threshold_10kmh, align 4
  store i32 100, i32* @brake_acc_nodiv_ctrl_B_local_ABS_FR_Wheel_Threshold_10kmh, align 4
  store i32 0, i32* @test_global_condition1, align 4
  store i32 0, i32* @test_global_var1, align 4
  store i32 0, i32* @test_global_condition2, align 4
  store i32 0, i32* @test_global_var2, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_RT_X0, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_B_local_RT_h, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_RT4_X0, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_B_local_RT4, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_RT1_X0, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_B_local_RT1, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_RT2_X0, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_B_local_RT2, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_RT3_X0, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_B_local_RT3, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain1, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_B_local_RT14, align 4
  store i32 0, i32* @Distribution_idx, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain2, align 4
  store i32 0, i32* @Distribution_idx_0, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain3, align 4
  store i32 0, i32* @Distribution_idx_1, align 4
  store i32 0, i32* @RT9, align 4
  store i32 0, i32* @RT10, align 4
  store i32 0, i32* @vkmh, align 4
  store i32 0, i32* @RT11, align 4
  store i32 0, i32* @RT12, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_average_rpm_Gain, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_wgrads_Gain, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_vkmh_Gain, align 4
  store [10000 x i32] zeroinitializer, [10000 x i32]* @test_global_array, align 4
  store i32 0, i32* @test_global_condition3, align 4
  store i32 0, i32* @test_global_condition4, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_Distribution_Gain0, align 4
  store i32 0, i32* @RT_Buffer0, align 4
  store i32 0, i32* @RT4_Buffer0, align 4
  store i32 0, i32* @RT1_Buffer0, align 4
  store i32 0, i32* @RT2_Buffer0, align 4
  store i32 0, i32* @RT3_Buffer0, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_B_local_RTH, align 4
  store i32 0, i32* @brake_acc_nodiv_ctrl_P_Gain1_Gain, align 4
  store i32 0, i32* @RT14, align 4
  store i32 0, i32* @RT0_Buffer0, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @test_global_var3, align 4
  ret void
}

declare void @__dd4av_assert_fail__(i32, i32)

attributes #0 = { noinline nounwind optnone uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { argmemonly nofree nosync nounwind willreturn }
attributes #3 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!108, !109, !110}
!llvm.ident = !{!111}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_B_local_ABS_FL_Wheel_Threshold_10kmh", scope: !2, file: !3, line: 172, type: !8, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "brake1.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AV_NI/brake1")
!4 = !{}
!5 = !{!0, !6, !9, !11, !13, !15, !17, !19, !21, !23, !25, !27, !29, !31, !33, !35, !37, !39, !41, !43, !45, !47, !49, !51, !53, !55, !57, !59, !61, !63, !65, !67, !69, !71, !73, !75, !77, !79, !81, !83, !85, !87, !89, !94, !96, !98, !100, !102, !104, !106}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression())
!7 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_B_local_ABS_RL_Wheel_Threshold_10kmh", scope: !2, file: !3, line: 173, type: !8, isLocal: false, isDefinition: true)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_B_local_ABS_RR_Wheel_Threshold_10kmh", scope: !2, file: !3, line: 174, type: !8, isLocal: false, isDefinition: true)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_B_local_ABS_FR_Wheel_Threshold_10kmh", scope: !2, file: !3, line: 175, type: !8, isLocal: false, isDefinition: true)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_B_local_RT_h", scope: !2, file: !3, line: 164, type: !8, isLocal: false, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_B_local_RTH", scope: !2, file: !3, line: 165, type: !8, isLocal: false, isDefinition: true)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_B_local_RT4", scope: !2, file: !3, line: 166, type: !8, isLocal: false, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_B_local_RT1", scope: !2, file: !3, line: 167, type: !8, isLocal: false, isDefinition: true)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_B_local_RT2", scope: !2, file: !3, line: 168, type: !8, isLocal: false, isDefinition: true)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_B_local_RT3", scope: !2, file: !3, line: 169, type: !8, isLocal: false, isDefinition: true)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_B_local_RT14", scope: !2, file: !3, line: 170, type: !8, isLocal: false, isDefinition: true)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_RT_X0", scope: !2, file: !3, line: 177, type: !8, isLocal: false, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_RT4_X0", scope: !2, file: !3, line: 178, type: !8, isLocal: false, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_RT1_X0", scope: !2, file: !3, line: 179, type: !8, isLocal: false, isDefinition: true)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_RT2_X0", scope: !2, file: !3, line: 180, type: !8, isLocal: false, isDefinition: true)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_RT3_X0", scope: !2, file: !3, line: 181, type: !8, isLocal: false, isDefinition: true)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_Gain1_Gain", scope: !2, file: !3, line: 183, type: !8, isLocal: false, isDefinition: true)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_Distribution_Gain0", scope: !2, file: !3, line: 185, type: !8, isLocal: false, isDefinition: true)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_Distribution_Gain1", scope: !2, file: !3, line: 186, type: !8, isLocal: false, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_Distribution_Gain2", scope: !2, file: !3, line: 187, type: !8, isLocal: false, isDefinition: true)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_Distribution_Gain3", scope: !2, file: !3, line: 188, type: !8, isLocal: false, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_average_rpm_Gain", scope: !2, file: !3, line: 191, type: !8, isLocal: false, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_wgrads_Gain", scope: !2, file: !3, line: 192, type: !8, isLocal: false, isDefinition: true)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "brake_acc_nodiv_ctrl_P_vkmh_Gain", scope: !2, file: !3, line: 193, type: !8, isLocal: false, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(name: "vkmh", scope: !2, file: !3, line: 246, type: !8, isLocal: false, isDefinition: true)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "RT9", scope: !2, file: !3, line: 248, type: !8, isLocal: false, isDefinition: true)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(name: "RT10", scope: !2, file: !3, line: 249, type: !8, isLocal: false, isDefinition: true)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(name: "RT11", scope: !2, file: !3, line: 250, type: !8, isLocal: false, isDefinition: true)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "RT12", scope: !2, file: !3, line: 251, type: !8, isLocal: false, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(name: "RT14", scope: !2, file: !3, line: 252, type: !8, isLocal: false, isDefinition: true)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(name: "RT_Buffer0", scope: !2, file: !3, line: 254, type: !8, isLocal: false, isDefinition: true)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "RT0_Buffer0", scope: !2, file: !3, line: 255, type: !8, isLocal: false, isDefinition: true)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(name: "RT1_Buffer0", scope: !2, file: !3, line: 256, type: !8, isLocal: false, isDefinition: true)
!71 = !DIGlobalVariableExpression(var: !72, expr: !DIExpression())
!72 = distinct !DIGlobalVariable(name: "RT2_Buffer0", scope: !2, file: !3, line: 257, type: !8, isLocal: false, isDefinition: true)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(name: "RT3_Buffer0", scope: !2, file: !3, line: 258, type: !8, isLocal: false, isDefinition: true)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(name: "RT4_Buffer0", scope: !2, file: !3, line: 259, type: !8, isLocal: false, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "Distribution_idx", scope: !2, file: !3, line: 261, type: !8, isLocal: false, isDefinition: true)
!79 = !DIGlobalVariableExpression(var: !80, expr: !DIExpression())
!80 = distinct !DIGlobalVariable(name: "Distribution_idx_0", scope: !2, file: !3, line: 262, type: !8, isLocal: false, isDefinition: true)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(name: "Distribution_idx_1", scope: !2, file: !3, line: 263, type: !8, isLocal: false, isDefinition: true)
!83 = !DIGlobalVariableExpression(var: !84, expr: !DIExpression())
!84 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 266, type: !8, isLocal: false, isDefinition: true)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 266, type: !8, isLocal: false, isDefinition: true)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 266, type: !8, isLocal: false, isDefinition: true)
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(name: "test_global_array", scope: !2, file: !3, line: 268, type: !91, isLocal: false, isDefinition: true)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 320000, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 10000)
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(name: "test_global_var1", scope: !2, file: !3, line: 269, type: !8, isLocal: false, isDefinition: true)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(name: "test_global_var2", scope: !2, file: !3, line: 270, type: !8, isLocal: false, isDefinition: true)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(name: "test_global_var3", scope: !2, file: !3, line: 271, type: !8, isLocal: false, isDefinition: true)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(name: "test_global_condition1", scope: !2, file: !3, line: 272, type: !8, isLocal: false, isDefinition: true)
!102 = !DIGlobalVariableExpression(var: !103, expr: !DIExpression())
!103 = distinct !DIGlobalVariable(name: "test_global_condition2", scope: !2, file: !3, line: 273, type: !8, isLocal: false, isDefinition: true)
!104 = !DIGlobalVariableExpression(var: !105, expr: !DIExpression())
!105 = distinct !DIGlobalVariable(name: "test_global_condition3", scope: !2, file: !3, line: 274, type: !8, isLocal: false, isDefinition: true)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(name: "test_global_condition4", scope: !2, file: !3, line: 275, type: !8, isLocal: false, isDefinition: true)
!108 = !{i32 7, !"Dwarf Version", i32 4}
!109 = !{i32 2, !"Debug Info Version", i32 3}
!110 = !{i32 1, !"wchar_size", i32 4}
!111 = !{!"clang version 12.0.1"}
!112 = distinct !DISubprogram(name: "JudgeCondi", scope: !3, file: !3, line: 279, type: !113, scopeLine: 279, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!113 = !DISubroutineType(types: !114)
!114 = !{null}
!115 = !DILocalVariable(name: "reader1", scope: !112, file: !3, line: 280, type: !8)
!116 = !DILocation(line: 280, column: 7, scope: !112)
!117 = !DILocalVariable(name: "reader2", scope: !112, file: !3, line: 280, type: !8)
!118 = !DILocation(line: 280, column: 16, scope: !112)
!119 = !DILocalVariable(name: "reader3", scope: !112, file: !3, line: 281, type: !8)
!120 = !DILocation(line: 281, column: 7, scope: !112)
!121 = !DILocalVariable(name: "reader4", scope: !112, file: !3, line: 281, type: !8)
!122 = !DILocation(line: 281, column: 16, scope: !112)
!123 = !DILocation(line: 283, column: 7, scope: !124)
!124 = distinct !DILexicalBlock(scope: !112, file: !3, line: 283, column: 7)
!125 = !DILocation(line: 283, column: 30, scope: !124)
!126 = !DILocation(line: 283, column: 7, scope: !112)
!127 = !DILocation(line: 283, column: 46, scope: !124)
!128 = !DILocation(line: 283, column: 44, scope: !124)
!129 = !DILocation(line: 283, column: 36, scope: !124)
!130 = !DILocation(line: 284, column: 7, scope: !131)
!131 = distinct !DILexicalBlock(scope: !112, file: !3, line: 284, column: 7)
!132 = !DILocation(line: 284, column: 30, scope: !131)
!133 = !DILocation(line: 284, column: 7, scope: !112)
!134 = !DILocation(line: 284, column: 46, scope: !131)
!135 = !DILocation(line: 284, column: 44, scope: !131)
!136 = !DILocation(line: 284, column: 36, scope: !131)
!137 = !DILocation(line: 286, column: 13, scope: !112)
!138 = !DILocation(line: 286, column: 11, scope: !112)
!139 = !DILocation(line: 287, column: 13, scope: !112)
!140 = !DILocation(line: 287, column: 11, scope: !112)
!141 = !DILocation(line: 288, column: 1, scope: !112)
!142 = distinct !DISubprogram(name: "task_compute", scope: !3, file: !3, line: 290, type: !113, scopeLine: 291, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!143 = !DILocation(line: 294, column: 13, scope: !142)
!144 = !DILocation(line: 298, column: 45, scope: !142)
!145 = !DILocation(line: 298, column: 43, scope: !142)
!146 = !DILocation(line: 301, column: 44, scope: !142)
!147 = !DILocation(line: 301, column: 42, scope: !142)
!148 = !DILocation(line: 304, column: 44, scope: !142)
!149 = !DILocation(line: 304, column: 42, scope: !142)
!150 = !DILocation(line: 307, column: 44, scope: !142)
!151 = !DILocation(line: 307, column: 42, scope: !142)
!152 = !DILocation(line: 310, column: 44, scope: !142)
!153 = !DILocation(line: 310, column: 42, scope: !142)
!154 = !DILocation(line: 320, column: 28, scope: !142)
!155 = !DILocation(line: 321, column: 13, scope: !142)
!156 = !DILocation(line: 320, column: 70, scope: !142)
!157 = !DILocation(line: 320, column: 26, scope: !142)
!158 = !DILocation(line: 322, column: 30, scope: !142)
!159 = !DILocation(line: 323, column: 13, scope: !142)
!160 = !DILocation(line: 322, column: 72, scope: !142)
!161 = !DILocation(line: 322, column: 28, scope: !142)
!162 = !DILocation(line: 324, column: 30, scope: !142)
!163 = !DILocation(line: 325, column: 13, scope: !142)
!164 = !DILocation(line: 324, column: 72, scope: !142)
!165 = !DILocation(line: 324, column: 28, scope: !142)
!166 = !DILocation(line: 339, column: 16, scope: !142)
!167 = !DILocation(line: 339, column: 20, scope: !142)
!168 = !DILocation(line: 339, column: 19, scope: !142)
!169 = !DILocation(line: 339, column: 14, scope: !142)
!170 = !DILocation(line: 340, column: 16, scope: !142)
!171 = !DILocation(line: 340, column: 23, scope: !142)
!172 = !DILocation(line: 340, column: 21, scope: !142)
!173 = !DILocation(line: 340, column: 14, scope: !142)
!174 = !DILocation(line: 341, column: 16, scope: !142)
!175 = !DILocation(line: 341, column: 23, scope: !142)
!176 = !DILocation(line: 341, column: 21, scope: !142)
!177 = !DILocation(line: 341, column: 14, scope: !142)
!178 = !DILocation(line: 342, column: 16, scope: !142)
!179 = !DILocation(line: 342, column: 23, scope: !142)
!180 = !DILocation(line: 342, column: 21, scope: !142)
!181 = !DILocation(line: 342, column: 14, scope: !142)
!182 = !DILocation(line: 343, column: 16, scope: !142)
!183 = !DILocation(line: 343, column: 23, scope: !142)
!184 = !DILocation(line: 343, column: 21, scope: !142)
!185 = !DILocation(line: 343, column: 14, scope: !142)
!186 = !DILocation(line: 344, column: 16, scope: !142)
!187 = !DILocation(line: 344, column: 23, scope: !142)
!188 = !DILocation(line: 344, column: 21, scope: !142)
!189 = !DILocation(line: 344, column: 14, scope: !142)
!190 = !DILocation(line: 346, column: 36, scope: !142)
!191 = !DILocation(line: 347, column: 13, scope: !192)
!192 = distinct !DILexicalBlock(scope: !142, file: !3, line: 347, column: 13)
!193 = !DILocation(line: 347, column: 36, scope: !192)
!194 = !DILocation(line: 347, column: 13, scope: !142)
!195 = !DILocation(line: 347, column: 59, scope: !192)
!196 = !DILocation(line: 347, column: 42, scope: !192)
!197 = !DILocation(line: 348, column: 13, scope: !198)
!198 = distinct !DILexicalBlock(scope: !142, file: !3, line: 348, column: 13)
!199 = !DILocation(line: 348, column: 36, scope: !198)
!200 = !DILocation(line: 348, column: 13, scope: !142)
!201 = !DILocation(line: 348, column: 59, scope: !198)
!202 = !DILocation(line: 348, column: 42, scope: !198)
!203 = !DILocation(line: 361, column: 22, scope: !142)
!204 = !DILocation(line: 361, column: 66, scope: !142)
!205 = !DILocation(line: 361, column: 64, scope: !142)
!206 = !DILocation(line: 361, column: 20, scope: !142)
!207 = !DILocation(line: 364, column: 23, scope: !142)
!208 = !DILocation(line: 364, column: 21, scope: !142)
!209 = !DILocation(line: 367, column: 23, scope: !142)
!210 = !DILocation(line: 367, column: 21, scope: !142)
!211 = !DILocation(line: 370, column: 23, scope: !142)
!212 = !DILocation(line: 370, column: 21, scope: !142)
!213 = !DILocation(line: 373, column: 23, scope: !142)
!214 = !DILocation(line: 373, column: 21, scope: !142)
!215 = !DILocation(line: 377, column: 1, scope: !142)
!216 = distinct !DISubprogram(name: "task_RR_Wheel", scope: !3, file: !3, line: 379, type: !113, scopeLine: 379, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!217 = !DILocation(line: 382, column: 9, scope: !216)
!218 = !DILocation(line: 383, column: 9, scope: !216)
!219 = !DILocation(line: 385, column: 12, scope: !220)
!220 = distinct !DILexicalBlock(scope: !216, file: !3, line: 385, column: 5)
!221 = !DILocation(line: 385, column: 10, scope: !220)
!222 = !DILocation(line: 385, column: 17, scope: !223)
!223 = distinct !DILexicalBlock(scope: !220, file: !3, line: 385, column: 5)
!224 = !DILocation(line: 385, column: 19, scope: !223)
!225 = !DILocation(line: 385, column: 5, scope: !220)
!226 = !DILocation(line: 386, column: 13, scope: !227)
!227 = distinct !DILexicalBlock(scope: !228, file: !3, line: 386, column: 13)
!228 = distinct !DILexicalBlock(scope: !223, file: !3, line: 385, column: 38)
!229 = !DILocation(line: 386, column: 15, scope: !227)
!230 = !DILocation(line: 386, column: 13, scope: !228)
!231 = !DILocation(line: 386, column: 54, scope: !227)
!232 = !DILocation(line: 386, column: 27, scope: !227)
!233 = !DILocation(line: 387, column: 13, scope: !234)
!234 = distinct !DILexicalBlock(scope: !228, file: !3, line: 387, column: 13)
!235 = !DILocation(line: 387, column: 15, scope: !234)
!236 = !DILocation(line: 387, column: 13, scope: !228)
!237 = !DILocation(line: 387, column: 61, scope: !234)
!238 = !DILocation(line: 387, column: 34, scope: !234)
!239 = !DILocation(line: 388, column: 5, scope: !228)
!240 = !DILocation(line: 385, column: 34, scope: !223)
!241 = !DILocation(line: 385, column: 5, scope: !223)
!242 = distinct !{!242, !225, !243, !244}
!243 = !DILocation(line: 388, column: 5, scope: !220)
!244 = !{!"llvm.loop.mustprogress"}
!245 = !DILocation(line: 389, column: 15, scope: !216)
!246 = !DILocation(line: 389, column: 42, scope: !216)
!247 = !DILocation(line: 389, column: 13, scope: !216)
!248 = !DILocation(line: 390, column: 14, scope: !216)
!249 = !DILocation(line: 390, column: 35, scope: !216)
!250 = !DILocation(line: 390, column: 12, scope: !216)
!251 = !DILocation(line: 392, column: 45, scope: !216)
!252 = !DILocation(line: 392, column: 43, scope: !216)
!253 = !DILocation(line: 394, column: 44, scope: !216)
!254 = !DILocation(line: 394, column: 42, scope: !216)
!255 = !DILocation(line: 396, column: 44, scope: !216)
!256 = !DILocation(line: 396, column: 42, scope: !216)
!257 = !DILocation(line: 398, column: 44, scope: !216)
!258 = !DILocation(line: 398, column: 42, scope: !216)
!259 = !DILocation(line: 400, column: 44, scope: !216)
!260 = !DILocation(line: 400, column: 42, scope: !216)
!261 = !DILocation(line: 408, column: 45, scope: !216)
!262 = !DILocation(line: 408, column: 43, scope: !216)
!263 = !DILocation(line: 410, column: 44, scope: !216)
!264 = !DILocation(line: 410, column: 42, scope: !216)
!265 = !DILocation(line: 412, column: 20, scope: !216)
!266 = !DILocation(line: 417, column: 66, scope: !216)
!267 = !DILocation(line: 417, column: 64, scope: !216)
!268 = !DILocation(line: 417, column: 17, scope: !216)
!269 = !DILocation(line: 419, column: 13, scope: !216)
!270 = !DILocation(line: 419, column: 21, scope: !216)
!271 = !DILocation(line: 419, column: 11, scope: !216)
!272 = !DILocation(line: 420, column: 13, scope: !216)
!273 = !DILocation(line: 420, column: 17, scope: !216)
!274 = !DILocation(line: 420, column: 15, scope: !216)
!275 = !DILocation(line: 420, column: 11, scope: !216)
!276 = !DILocation(line: 422, column: 13, scope: !216)
!277 = !DILocation(line: 424, column: 13, scope: !278)
!278 = distinct !DILexicalBlock(scope: !216, file: !3, line: 424, column: 13)
!279 = !DILocation(line: 424, column: 18, scope: !278)
!280 = !DILocation(line: 424, column: 15, scope: !278)
!281 = !DILocation(line: 424, column: 13, scope: !216)
!282 = !DILocation(line: 425, column: 15, scope: !283)
!283 = distinct !DILexicalBlock(scope: !278, file: !3, line: 424, column: 43)
!284 = !DILocation(line: 426, column: 9, scope: !283)
!285 = !DILocation(line: 427, column: 17, scope: !286)
!286 = distinct !DILexicalBlock(scope: !278, file: !3, line: 426, column: 16)
!287 = !DILocation(line: 428, column: 17, scope: !288)
!288 = distinct !DILexicalBlock(scope: !286, file: !3, line: 428, column: 17)
!289 = !DILocation(line: 428, column: 22, scope: !288)
!290 = !DILocation(line: 428, column: 19, scope: !288)
!291 = !DILocation(line: 428, column: 17, scope: !286)
!292 = !DILocation(line: 429, column: 19, scope: !293)
!293 = distinct !DILexicalBlock(scope: !288, file: !3, line: 428, column: 47)
!294 = !DILocation(line: 430, column: 13, scope: !293)
!295 = !DILocation(line: 439, column: 13, scope: !216)
!296 = !DILocation(line: 441, column: 84, scope: !216)
!297 = !DILocation(line: 441, column: 82, scope: !216)
!298 = !DILocation(line: 441, column: 13, scope: !216)
!299 = !DILocation(line: 442, column: 13, scope: !300)
!300 = distinct !DILexicalBlock(scope: !216, file: !3, line: 442, column: 13)
!301 = !DILocation(line: 442, column: 20, scope: !300)
!302 = !DILocation(line: 442, column: 18, scope: !300)
!303 = !DILocation(line: 442, column: 13, scope: !216)
!304 = !DILocation(line: 443, column: 36, scope: !305)
!305 = distinct !DILexicalBlock(scope: !300, file: !3, line: 442, column: 26)
!306 = !DILocation(line: 444, column: 9, scope: !305)
!307 = !DILocation(line: 445, column: 36, scope: !308)
!308 = distinct !DILexicalBlock(scope: !300, file: !3, line: 444, column: 16)
!309 = !DILocation(line: 449, column: 13, scope: !216)
!310 = !DILocation(line: 450, column: 13, scope: !311)
!311 = distinct !DILexicalBlock(scope: !216, file: !3, line: 450, column: 13)
!312 = !DILocation(line: 450, column: 49, scope: !311)
!313 = !DILocation(line: 450, column: 46, scope: !311)
!314 = !DILocation(line: 450, column: 13, scope: !216)
!315 = !DILocation(line: 456, column: 17, scope: !316)
!316 = distinct !DILexicalBlock(scope: !317, file: !3, line: 456, column: 17)
!317 = distinct !DILexicalBlock(scope: !311, file: !3, line: 450, column: 82)
!318 = !DILocation(line: 456, column: 17, scope: !317)
!319 = !DILocation(line: 457, column: 75, scope: !320)
!320 = distinct !DILexicalBlock(scope: !316, file: !3, line: 456, column: 41)
!321 = !DILocation(line: 458, column: 13, scope: !320)
!322 = !DILocation(line: 459, column: 77, scope: !323)
!323 = distinct !DILexicalBlock(scope: !316, file: !3, line: 458, column: 20)
!324 = !DILocation(line: 459, column: 75, scope: !323)
!325 = !DILocation(line: 462, column: 9, scope: !317)
!326 = !DILocation(line: 465, column: 73, scope: !327)
!327 = distinct !DILexicalBlock(scope: !311, file: !3, line: 462, column: 16)
!328 = !DILocation(line: 465, column: 71, scope: !327)
!329 = !DILocation(line: 474, column: 44, scope: !216)
!330 = !DILocation(line: 474, column: 42, scope: !216)
!331 = !DILocation(line: 482, column: 15, scope: !216)
!332 = !DILocation(line: 482, column: 13, scope: !216)
!333 = !DILocation(line: 484, column: 5, scope: !216)
!334 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 492, type: !113, scopeLine: 492, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!335 = !DILocation(line: 494, column: 1, scope: !334)
!336 = distinct !DISubprogram(name: "main_isr", scope: !3, file: !3, line: 495, type: !113, scopeLine: 495, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!337 = !DILocation(line: 496, column: 28, scope: !336)
!338 = !DILocation(line: 497, column: 28, scope: !336)
!339 = !DILocation(line: 498, column: 28, scope: !336)
!340 = !DILocation(line: 499, column: 28, scope: !336)
!341 = !DILocation(line: 280, column: 7, scope: !112, inlinedAt: !342)
!342 = distinct !DILocation(line: 500, column: 5, scope: !336)
!343 = !DILocation(line: 283, column: 7, scope: !124, inlinedAt: !342)
!344 = !DILocation(line: 283, column: 30, scope: !124, inlinedAt: !342)
!345 = !DILocation(line: 283, column: 7, scope: !112, inlinedAt: !342)
!346 = !DILocation(line: 283, column: 46, scope: !124, inlinedAt: !342)
!347 = !DILocation(line: 283, column: 44, scope: !124, inlinedAt: !342)
!348 = !DILocation(line: 283, column: 36, scope: !124, inlinedAt: !342)
!349 = !DILocation(line: 284, column: 7, scope: !131, inlinedAt: !342)
!350 = !DILocation(line: 284, column: 30, scope: !131, inlinedAt: !342)
!351 = !DILocation(line: 284, column: 7, scope: !112, inlinedAt: !342)
!352 = !DILocation(line: 284, column: 46, scope: !131, inlinedAt: !342)
!353 = !DILocation(line: 284, column: 44, scope: !131, inlinedAt: !342)
!354 = !DILocation(line: 284, column: 36, scope: !131, inlinedAt: !342)
!355 = !DILocation(line: 286, column: 13, scope: !112, inlinedAt: !342)
!356 = !DILocation(line: 286, column: 11, scope: !112, inlinedAt: !342)
!357 = !DILocation(line: 287, column: 13, scope: !112, inlinedAt: !342)
!358 = !DILocation(line: 287, column: 11, scope: !112, inlinedAt: !342)
!359 = !DILocation(line: 288, column: 1, scope: !112, inlinedAt: !342)
!360 = !DILocation(line: 501, column: 1, scope: !336)
!361 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 502, type: !362, scopeLine: 503, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!362 = !DISubroutineType(types: !363)
!363 = !{!8}
!364 = !DILocation(line: 506, column: 28, scope: !361)
!365 = !DILocation(line: 507, column: 28, scope: !361)
!366 = !DILocation(line: 508, column: 28, scope: !361)
!367 = !DILocation(line: 509, column: 28, scope: !361)
!368 = !DILocation(line: 510, column: 5, scope: !361)
!369 = !DILocation(line: 520, column: 5, scope: !361)
