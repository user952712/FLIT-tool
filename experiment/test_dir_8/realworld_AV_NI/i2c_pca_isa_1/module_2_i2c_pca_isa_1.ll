; ModuleID = 'module_1_i2c_pca_isa_1.ll'
source_filename = "i2c_pca_isa_1.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@global_dev = dso_local global i32 0, align 4, !dbg !0
@irq = dso_local global i32 0, align 4, !dbg !9
@global_id = dso_local global i32 0, align 4, !dbg !11
@test_global_condition1 = dso_local global i32 0, align 4, !dbg !31
@test_global_var1 = dso_local global i32 0, align 4, !dbg !25
@test_global_condition2 = dso_local global i32 0, align 4, !dbg !33
@test_global_var2 = dso_local global i32 0, align 4, !dbg !27
@test_global_var3 = dso_local global i32 0, align 4, !dbg !29
@cnt1 = dso_local global i32 0, align 4, !dbg !13
@cnt2 = dso_local global i32 0, align 4, !dbg !15
@test_global_condition4 = dso_local global i32 0, align 4, !dbg !37
@cnt3 = dso_local global i32 0, align 4, !dbg !17
@test_global_condition3 = dso_local global i32 0, align 4, !dbg !35
@cnt4 = dso_local global i32 0, align 4, !dbg !19
@global_clock = dso_local global i32 0, align 4, !dbg !6
@cnt5 = dso_local global i32 0, align 4, !dbg !21
@cnt6 = dso_local global i32 0, align 4, !dbg !23
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [5 x void ()*] [void ()* @main_isr, void ()* @req1, void ()* @req2, void ()* @req3, void ()* @req4]
@__thread_functions__ = constant void ()** getelementptr inbounds ([5 x void ()*], [5 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 5
@__thread_priorities_internal_array = private constant [5 x i32] [i32 0, i32 2, i32 2, i32 2, i32 2]
@__thread_priorities__ = constant i32* getelementptr inbounds ([5 x i32], [5 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @pca_isa_probe(i32 %dev, i32 %id) #0 !dbg !43 {
entry:
  %dev.addr = alloca i32, align 4
  %id.addr = alloca i32, align 4
  store i32 %dev, i32* %dev.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %dev.addr, metadata !46, metadata !DIExpression()), !dbg !47
  store i32 %id, i32* %id.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %id.addr, metadata !48, metadata !DIExpression()), !dbg !49
  %0 = load i32, i32* @global_dev, align 4, !dbg !50
  %1 = load i32, i32* %dev.addr, align 4, !dbg !52
  %cmp = icmp ne i32 %0, %1, !dbg !53
  br i1 %cmp, label %if.then, label %if.end, !dbg !54

if.then:                                          ; preds = %entry
  br label %if.end, !dbg !55

if.end:                                           ; preds = %if.then, %entry
  %2 = load i32, i32* @irq, align 4, !dbg !57
  %cmp1 = icmp sgt i32 %2, -1, !dbg !59
  br i1 %cmp1, label %if.then2, label %if.end6, !dbg !60

if.then2:                                         ; preds = %if.end
  %3 = load i32, i32* @global_id, align 4, !dbg !61
  %4 = load i32, i32* %id.addr, align 4, !dbg !64
  %cmp3 = icmp ne i32 %3, %4, !dbg !65
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !66

if.then4:                                         ; preds = %if.then2
  br label %if.end5, !dbg !67

if.end5:                                          ; preds = %if.then4, %if.then2
  br label %if.end6, !dbg !69

if.end6:                                          ; preds = %if.end5, %if.end
  ret void, !dbg !70
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @pca_isa_init(i32 %dev, i32 %id) #0 !dbg !71 {
entry:
  %dev.addr = alloca i32, align 4
  %id.addr = alloca i32, align 4
  store i32 %dev, i32* %dev.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %dev.addr, metadata !72, metadata !DIExpression()), !dbg !73
  store i32 %id, i32* %id.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %id.addr, metadata !74, metadata !DIExpression()), !dbg !75
  %0 = load i32, i32* %id.addr, align 4, !dbg !76
  store i32 %0, i32* @global_id, align 4, !dbg !77
  %1 = load i32, i32* %dev.addr, align 4, !dbg !78
  store i32 %1, i32* @global_dev, align 4, !dbg !79
  ret void, !dbg !80
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @pca_isa_exit() #0 !dbg !81 {
entry:
  store i32 -1, i32* @global_id, align 4, !dbg !84
  store i32 -1, i32* @global_dev, align 4, !dbg !85
  ret void, !dbg !86
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @JudgeCondi() #0 !dbg !87 {
entry:
  %reader1 = alloca i32, align 4
  %reader2 = alloca i32, align 4
  %reader3 = alloca i32, align 4
  %reader4 = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %reader1, metadata !88, metadata !DIExpression()), !dbg !89
  call void @llvm.dbg.declare(metadata i32* %reader2, metadata !90, metadata !DIExpression()), !dbg !91
  call void @llvm.dbg.declare(metadata i32* %reader3, metadata !92, metadata !DIExpression()), !dbg !93
  call void @llvm.dbg.declare(metadata i32* %reader4, metadata !94, metadata !DIExpression()), !dbg !95
  %0 = load i32, i32* @test_global_condition1, align 4, !dbg !96
  %cmp = icmp eq i32 %0, 1, !dbg !98
  br i1 %cmp, label %if.then, label %if.end, !dbg !99

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @test_global_var1, align 4, !dbg !100
  store i32 %1, i32* %reader1, align 4, !dbg !101
  br label %if.end, !dbg !102

if.end:                                           ; preds = %if.then, %entry
  %2 = load i32, i32* @test_global_condition2, align 4, !dbg !103
  %cmp1 = icmp eq i32 %2, 1, !dbg !105
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !106

if.then2:                                         ; preds = %if.end
  %3 = load i32, i32* @test_global_var1, align 4, !dbg !107
  store i32 %3, i32* %reader2, align 4, !dbg !108
  br label %if.end3, !dbg !109

if.end3:                                          ; preds = %if.then2, %if.end
  %4 = load i32, i32* @test_global_var2, align 4, !dbg !110
  store i32 %4, i32* %reader3, align 4, !dbg !111
  %5 = load i32, i32* @test_global_var2, align 4, !dbg !112
  store i32 %5, i32* %reader4, align 4, !dbg !113
  ret void, !dbg !114
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @req1() #0 !dbg !115 {
entry:
  call void @_sym_notify_basic_block(i64 103762848)
  %dev.addr.i1 = alloca i32, align 4
  %id.addr.i2 = alloca i32, align 4
  %dev.addr.i = alloca i32, align 4
  %id.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i8* null, i1 true), !dbg !116
  store i32 51, i32* @test_global_var3, align 4, !dbg !116
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !117
  store i32 1, i32* @irq, align 4, !dbg !117
  %0 = bitcast i32* %dev.addr.i to i8*
  %1 = bitcast i32* %id.addr.i to i8*
  %2 = ptrtoint i32* %dev.addr.i to i64
  call void @_sym_write_memory(i64 %2, i64 4, i8* null, i1 true)
  store i32 1, i32* %dev.addr.i, align 4
  %3 = ptrtoint i32* %id.addr.i to i64
  call void @_sym_write_memory(i64 %3, i64 4, i8* null, i1 true)
  store i32 1, i32* %id.addr.i, align 4
  %4 = ptrtoint i32* %id.addr.i to i64, !dbg !118
  %5 = call i8* @_sym_read_memory(i64 %4, i64 4, i1 true), !dbg !118
  %6 = load i32, i32* %id.addr.i, align 4, !dbg !118
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* %5, i1 true), !dbg !120
  store i32 %6, i32* @global_id, align 4, !dbg !120
  %7 = ptrtoint i32* %dev.addr.i to i64, !dbg !121
  %8 = call i8* @_sym_read_memory(i64 %7, i64 4, i1 true), !dbg !121
  %9 = load i32, i32* %dev.addr.i, align 4, !dbg !121
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* %8, i1 true), !dbg !122
  store i32 %9, i32* @global_dev, align 4, !dbg !122
  %10 = bitcast i32* %dev.addr.i to i8*, !dbg !123
  %11 = bitcast i32* %id.addr.i to i8*, !dbg !123
  %12 = bitcast i32* %dev.addr.i1 to i8*
  %13 = bitcast i32* %id.addr.i2 to i8*
  %14 = ptrtoint i32* %dev.addr.i1 to i64
  call void @_sym_write_memory(i64 %14, i64 4, i8* null, i1 true)
  store i32 1, i32* %dev.addr.i1, align 4
  %15 = ptrtoint i32* %id.addr.i2 to i64
  call void @_sym_write_memory(i64 %15, i64 4, i8* null, i1 true)
  store i32 1, i32* %id.addr.i2, align 4
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i1 true), !dbg !124
  %17 = load i32, i32* @global_dev, align 4, !dbg !124
  %18 = ptrtoint i32* %dev.addr.i1 to i64, !dbg !126
  %19 = call i8* @_sym_read_memory(i64 %18, i64 4, i1 true), !dbg !126
  %20 = load i32, i32* %dev.addr.i1, align 4, !dbg !126
  %21 = icmp eq i8* null, %16, !dbg !127
  %22 = icmp eq i8* null, %19, !dbg !127
  %23 = and i1 %21, %22, !dbg !127
  br i1 %23, label %entry.split.split, label %entry.split, !dbg !127

entry.split:                                      ; preds = %entry
  br i1 %21, label %24, label %27, !dbg !127

24:                                               ; preds = %entry.split
  %25 = zext i32 %17 to i64, !dbg !127
  %26 = call i8* @_sym_build_integer(i64 %25, i8 32), !dbg !127
  br label %27, !dbg !127

27:                                               ; preds = %24, %entry.split
  %28 = phi i8* [ %16, %entry.split ], [ %26, %24 ], !dbg !127
  br i1 %22, label %29, label %32, !dbg !127

29:                                               ; preds = %27
  %30 = zext i32 %20 to i64, !dbg !127
  %31 = call i8* @_sym_build_integer(i64 %30, i8 32), !dbg !127
  br label %32, !dbg !127

32:                                               ; preds = %29, %27
  %33 = phi i8* [ %19, %27 ], [ %31, %29 ], !dbg !127
  %34 = call i8* @_sym_build_not_equal(i8* %28, i8* %33), !dbg !127
  br label %entry.split.split, !dbg !127

entry.split.split:                                ; preds = %32, %entry
  %35 = phi i8* [ null, %entry ], [ %34, %32 ], !dbg !127
  %cmp.i = icmp ne i32 %17, %20, !dbg !127
  %36 = icmp eq i8* null, %35, !dbg !128
  br i1 %36, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !128

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %35, i1 %cmp.i, i64 103875984, i32 0, i32 1, i32 196), !dbg !128
  br label %entry.split.split.split.split, !dbg !128

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !128

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 103905808), !dbg !129
  br label %if.end.i, !dbg !129

if.end.i:                                         ; preds = %if.then.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 103874944), !dbg !130
  %37 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !130
  %38 = load i32, i32* @irq, align 4, !dbg !130
  %39 = icmp eq i8* null, %37, !dbg !131
  br i1 %39, label %if.end.i.split.split, label %if.end.i.split, !dbg !131

if.end.i.split:                                   ; preds = %if.end.i
  %40 = call i8* @_sym_build_integer(i64 4294967295, i8 32), !dbg !131
  %41 = call i8* @_sym_build_signed_greater_than(i8* %37, i8* %40), !dbg !131
  br label %if.end.i.split.split, !dbg !131

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %42 = phi i8* [ null, %if.end.i ], [ %41, %if.end.i.split ], !dbg !131
  %cmp1.i = icmp sgt i32 %38, -1, !dbg !131
  %43 = icmp eq i8* null, %42, !dbg !132
  br i1 %43, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !132

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %42, i1 %cmp1.i, i64 103747408, i32 1, i32 1, i32 199), !dbg !132
  br label %if.end.i.split.split.split.split, !dbg !132

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %pca_isa_probe.exit, !dbg !132

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103747616), !dbg !133
  %44 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i1 true), !dbg !133
  %45 = load i32, i32* @global_id, align 4, !dbg !133
  %46 = ptrtoint i32* %id.addr.i2 to i64, !dbg !134
  %47 = call i8* @_sym_read_memory(i64 %46, i64 4, i1 true), !dbg !134
  %48 = load i32, i32* %id.addr.i2, align 4, !dbg !134
  %49 = icmp eq i8* null, %44, !dbg !135
  %50 = icmp eq i8* null, %47, !dbg !135
  %51 = and i1 %49, %50, !dbg !135
  br i1 %51, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !135

if.then2.i.split:                                 ; preds = %if.then2.i
  br i1 %49, label %52, label %55, !dbg !135

52:                                               ; preds = %if.then2.i.split
  %53 = zext i32 %45 to i64, !dbg !135
  %54 = call i8* @_sym_build_integer(i64 %53, i8 32), !dbg !135
  br label %55, !dbg !135

55:                                               ; preds = %52, %if.then2.i.split
  %56 = phi i8* [ %44, %if.then2.i.split ], [ %54, %52 ], !dbg !135
  br i1 %50, label %57, label %60, !dbg !135

57:                                               ; preds = %55
  %58 = zext i32 %48 to i64, !dbg !135
  %59 = call i8* @_sym_build_integer(i64 %58, i8 32), !dbg !135
  br label %60, !dbg !135

60:                                               ; preds = %57, %55
  %61 = phi i8* [ %47, %55 ], [ %59, %57 ], !dbg !135
  %62 = call i8* @_sym_build_not_equal(i8* %56, i8* %61), !dbg !135
  br label %if.then2.i.split.split, !dbg !135

if.then2.i.split.split:                           ; preds = %60, %if.then2.i
  %63 = phi i8* [ null, %if.then2.i ], [ %62, %60 ], !dbg !135
  %cmp3.i = icmp ne i32 %45, %48, !dbg !135
  %64 = icmp eq i8* null, %63, !dbg !136
  br i1 %64, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !136

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %63, i1 %cmp3.i, i64 103748208, i32 2, i32 1, i32 200), !dbg !136
  br label %if.then2.i.split.split.split.split, !dbg !136

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  br i1 %cmp3.i, label %if.then4.i, label %if.end5.i, !dbg !136

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103748528), !dbg !137
  br label %if.end5.i, !dbg !137

if.end5.i:                                        ; preds = %if.then4.i, %if.then2.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103748288), !dbg !138
  br label %pca_isa_probe.exit, !dbg !138

pca_isa_probe.exit:                               ; preds = %if.end5.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103896496), !dbg !139
  %65 = bitcast i32* %dev.addr.i1 to i8*, !dbg !139
  %66 = bitcast i32* %id.addr.i2 to i8*, !dbg !139
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !140
  store i32 -1, i32* @global_id, align 4, !dbg !140
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !142
  store i32 -1, i32* @global_dev, align 4, !dbg !142
  %67 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !143
  %68 = load i32, i32* @cnt1, align 4, !dbg !143
  %69 = icmp eq i8* null, %67, !dbg !143
  br i1 %69, label %pca_isa_probe.exit.split.split, label %pca_isa_probe.exit.split, !dbg !143

pca_isa_probe.exit.split:                         ; preds = %pca_isa_probe.exit
  %70 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !143
  %71 = call i8* @_sym_build_add(i8* %67, i8* %70), !dbg !143
  br label %pca_isa_probe.exit.split.split, !dbg !143

pca_isa_probe.exit.split.split:                   ; preds = %pca_isa_probe.exit.split, %pca_isa_probe.exit
  %72 = phi i8* [ null, %pca_isa_probe.exit ], [ %71, %pca_isa_probe.exit.split ], !dbg !143
  %inc = add nsw i32 %68, 1, !dbg !143
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %72, i1 true), !dbg !143
  store i32 %inc, i32* @cnt1, align 4, !dbg !143
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i8* null, i1 true), !dbg !144
  store i32 68, i32* @test_global_var3, align 4, !dbg !144
  ret void, !dbg !145
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @req2() #0 !dbg !146 {
entry:
  call void @_sym_notify_basic_block(i64 103765344)
  %dev.addr.i1 = alloca i32, align 4
  %id.addr.i2 = alloca i32, align 4
  %dev.addr.i = alloca i32, align 4
  %id.addr.i = alloca i32, align 4
  %reader = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !147
  store i32 2, i32* @irq, align 4, !dbg !147
  %0 = bitcast i32* %dev.addr.i to i8*
  %1 = bitcast i32* %id.addr.i to i8*
  %2 = ptrtoint i32* %dev.addr.i to i64
  call void @_sym_write_memory(i64 %2, i64 4, i8* null, i1 true)
  store i32 2, i32* %dev.addr.i, align 4
  %3 = ptrtoint i32* %id.addr.i to i64
  call void @_sym_write_memory(i64 %3, i64 4, i8* null, i1 true)
  store i32 2, i32* %id.addr.i, align 4
  %4 = ptrtoint i32* %id.addr.i to i64, !dbg !148
  %5 = call i8* @_sym_read_memory(i64 %4, i64 4, i1 true), !dbg !148
  %6 = load i32, i32* %id.addr.i, align 4, !dbg !148
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* %5, i1 true), !dbg !150
  store i32 %6, i32* @global_id, align 4, !dbg !150
  %7 = ptrtoint i32* %dev.addr.i to i64, !dbg !151
  %8 = call i8* @_sym_read_memory(i64 %7, i64 4, i1 true), !dbg !151
  %9 = load i32, i32* %dev.addr.i, align 4, !dbg !151
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* %8, i1 true), !dbg !152
  store i32 %9, i32* @global_dev, align 4, !dbg !152
  %10 = bitcast i32* %dev.addr.i to i8*, !dbg !153
  %11 = bitcast i32* %id.addr.i to i8*, !dbg !153
  %12 = bitcast i32* %dev.addr.i1 to i8*
  %13 = bitcast i32* %id.addr.i2 to i8*
  %14 = ptrtoint i32* %dev.addr.i1 to i64
  call void @_sym_write_memory(i64 %14, i64 4, i8* null, i1 true)
  store i32 2, i32* %dev.addr.i1, align 4
  %15 = ptrtoint i32* %id.addr.i2 to i64
  call void @_sym_write_memory(i64 %15, i64 4, i8* null, i1 true)
  store i32 2, i32* %id.addr.i2, align 4
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i1 true), !dbg !154
  %17 = load i32, i32* @global_dev, align 4, !dbg !154
  %18 = ptrtoint i32* %dev.addr.i1 to i64, !dbg !156
  %19 = call i8* @_sym_read_memory(i64 %18, i64 4, i1 true), !dbg !156
  %20 = load i32, i32* %dev.addr.i1, align 4, !dbg !156
  %21 = icmp eq i8* null, %16, !dbg !157
  %22 = icmp eq i8* null, %19, !dbg !157
  %23 = and i1 %21, %22, !dbg !157
  br i1 %23, label %entry.split.split, label %entry.split, !dbg !157

entry.split:                                      ; preds = %entry
  br i1 %21, label %24, label %27, !dbg !157

24:                                               ; preds = %entry.split
  %25 = zext i32 %17 to i64, !dbg !157
  %26 = call i8* @_sym_build_integer(i64 %25, i8 32), !dbg !157
  br label %27, !dbg !157

27:                                               ; preds = %24, %entry.split
  %28 = phi i8* [ %16, %entry.split ], [ %26, %24 ], !dbg !157
  br i1 %22, label %29, label %32, !dbg !157

29:                                               ; preds = %27
  %30 = zext i32 %20 to i64, !dbg !157
  %31 = call i8* @_sym_build_integer(i64 %30, i8 32), !dbg !157
  br label %32, !dbg !157

32:                                               ; preds = %29, %27
  %33 = phi i8* [ %19, %27 ], [ %31, %29 ], !dbg !157
  %34 = call i8* @_sym_build_not_equal(i8* %28, i8* %33), !dbg !157
  br label %entry.split.split, !dbg !157

entry.split.split:                                ; preds = %32, %entry
  %35 = phi i8* [ null, %entry ], [ %34, %32 ], !dbg !157
  %cmp.i = icmp ne i32 %17, %20, !dbg !157
  %36 = icmp eq i8* null, %35, !dbg !158
  br i1 %36, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !158

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %35, i1 %cmp.i, i64 103902048, i32 3, i32 2, i32 196), !dbg !158
  br label %entry.split.split.split.split, !dbg !158

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !158

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 103915840), !dbg !159
  br label %if.end.i, !dbg !159

if.end.i:                                         ; preds = %if.then.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 103754560), !dbg !160
  %37 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !160
  %38 = load i32, i32* @irq, align 4, !dbg !160
  %39 = icmp eq i8* null, %37, !dbg !161
  br i1 %39, label %if.end.i.split.split, label %if.end.i.split, !dbg !161

if.end.i.split:                                   ; preds = %if.end.i
  %40 = call i8* @_sym_build_integer(i64 4294967295, i8 32), !dbg !161
  %41 = call i8* @_sym_build_signed_greater_than(i8* %37, i8* %40), !dbg !161
  br label %if.end.i.split.split, !dbg !161

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %42 = phi i8* [ null, %if.end.i ], [ %41, %if.end.i.split ], !dbg !161
  %cmp1.i = icmp sgt i32 %38, -1, !dbg !161
  %43 = icmp eq i8* null, %42, !dbg !162
  br i1 %43, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !162

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %42, i1 %cmp1.i, i64 103902592, i32 4, i32 2, i32 199), !dbg !162
  br label %if.end.i.split.split.split.split, !dbg !162

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %pca_isa_probe.exit, !dbg !162

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103902832), !dbg !163
  %44 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i1 true), !dbg !163
  %45 = load i32, i32* @global_id, align 4, !dbg !163
  %46 = ptrtoint i32* %id.addr.i2 to i64, !dbg !164
  %47 = call i8* @_sym_read_memory(i64 %46, i64 4, i1 true), !dbg !164
  %48 = load i32, i32* %id.addr.i2, align 4, !dbg !164
  %49 = icmp eq i8* null, %44, !dbg !165
  %50 = icmp eq i8* null, %47, !dbg !165
  %51 = and i1 %49, %50, !dbg !165
  br i1 %51, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !165

if.then2.i.split:                                 ; preds = %if.then2.i
  br i1 %49, label %52, label %55, !dbg !165

52:                                               ; preds = %if.then2.i.split
  %53 = zext i32 %45 to i64, !dbg !165
  %54 = call i8* @_sym_build_integer(i64 %53, i8 32), !dbg !165
  br label %55, !dbg !165

55:                                               ; preds = %52, %if.then2.i.split
  %56 = phi i8* [ %44, %if.then2.i.split ], [ %54, %52 ], !dbg !165
  br i1 %50, label %57, label %60, !dbg !165

57:                                               ; preds = %55
  %58 = zext i32 %48 to i64, !dbg !165
  %59 = call i8* @_sym_build_integer(i64 %58, i8 32), !dbg !165
  br label %60, !dbg !165

60:                                               ; preds = %57, %55
  %61 = phi i8* [ %47, %55 ], [ %59, %57 ], !dbg !165
  %62 = call i8* @_sym_build_not_equal(i8* %56, i8* %61), !dbg !165
  br label %if.then2.i.split.split, !dbg !165

if.then2.i.split.split:                           ; preds = %60, %if.then2.i
  %63 = phi i8* [ null, %if.then2.i ], [ %62, %60 ], !dbg !165
  %cmp3.i = icmp ne i32 %45, %48, !dbg !165
  %64 = icmp eq i8* null, %63, !dbg !166
  br i1 %64, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !166

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %63, i1 %cmp3.i, i64 103903424, i32 5, i32 2, i32 200), !dbg !166
  br label %if.then2.i.split.split.split.split, !dbg !166

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  br i1 %cmp3.i, label %if.then4.i, label %if.end5.i, !dbg !166

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103915600), !dbg !167
  br label %if.end5.i, !dbg !167

if.end5.i:                                        ; preds = %if.then4.i, %if.then2.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103903504), !dbg !168
  br label %pca_isa_probe.exit, !dbg !168

pca_isa_probe.exit:                               ; preds = %if.end5.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103908352), !dbg !169
  %65 = bitcast i32* %dev.addr.i1 to i8*, !dbg !169
  %66 = bitcast i32* %id.addr.i2 to i8*, !dbg !169
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !170
  store i32 -1, i32* @global_id, align 4, !dbg !170
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !172
  store i32 -1, i32* @global_dev, align 4, !dbg !172
  %67 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !173
  %68 = load i32, i32* @cnt2, align 4, !dbg !173
  %69 = icmp eq i8* null, %67, !dbg !173
  br i1 %69, label %pca_isa_probe.exit.split.split, label %pca_isa_probe.exit.split, !dbg !173

pca_isa_probe.exit.split:                         ; preds = %pca_isa_probe.exit
  %70 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !173
  %71 = call i8* @_sym_build_add(i8* %67, i8* %70), !dbg !173
  br label %pca_isa_probe.exit.split.split, !dbg !173

pca_isa_probe.exit.split.split:                   ; preds = %pca_isa_probe.exit.split, %pca_isa_probe.exit
  %72 = phi i8* [ null, %pca_isa_probe.exit ], [ %71, %pca_isa_probe.exit.split ], !dbg !173
  %inc = add nsw i32 %68, 1, !dbg !173
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %72, i1 true), !dbg !173
  store i32 %inc, i32* @cnt2, align 4, !dbg !173
  %73 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i1 true), !dbg !174
  %74 = load i32, i32* @test_global_var3, align 4, !dbg !174
  %75 = ptrtoint i32* %reader to i64, !dbg !175
  call void @_sym_write_memory(i64 %75, i64 4, i8* %73, i1 true), !dbg !175
  store i32 %74, i32* %reader, align 4, !dbg !175
  ret void, !dbg !176
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @req3() #0 !dbg !177 {
entry:
  call void @_sym_notify_basic_block(i64 103768320)
  %dev.addr.i1 = alloca i32, align 4
  %id.addr.i2 = alloca i32, align 4
  %dev.addr.i = alloca i32, align 4
  %id.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !178
  store i32 3, i32* @irq, align 4, !dbg !178
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !179
  %1 = load i32, i32* @irq, align 4, !dbg !179
  %2 = icmp eq i8* null, %0, !dbg !181
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !181

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 3, i8 32), !dbg !181
  %4 = call i8* @_sym_build_equal(i8* %0, i8* %3), !dbg !181
  br label %entry.split.split, !dbg !181

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !181
  %cmp = icmp eq i32 %1, 3, !dbg !181
  %6 = icmp eq i8* null, %5, !dbg !182
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !182

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 103770144, i32 6, i32 3, i32 327), !dbg !182
  br label %entry.split.split.split.split, !dbg !182

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end3, !dbg !182

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 103768736), !dbg !183
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i1 true), !dbg !183
  %8 = load i32, i32* @test_global_condition4, align 4, !dbg !183
  %9 = icmp eq i8* null, %7, !dbg !186
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !186

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !186
  %11 = call i8* @_sym_build_equal(i8* %7, i8* %10), !dbg !186
  br label %if.then.split.split, !dbg !186

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !186
  %cmp1 = icmp eq i32 %8, 0, !dbg !186
  %13 = icmp eq i8* null, %12, !dbg !187
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !187

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %cmp1, i64 103770720, i32 7, i32 3, i32 328), !dbg !187
  br label %if.then.split.split.split.split, !dbg !187

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %cmp1, label %if.then2, label %if.end, !dbg !187

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 103768816), !dbg !188
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i8* null, i1 true), !dbg !188
  store i32 34, i32* @test_global_var2, align 4, !dbg !188
  br label %if.end, !dbg !189

if.end:                                           ; preds = %if.then2, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 103768896), !dbg !190
  br label %if.end3, !dbg !190

if.end3:                                          ; preds = %if.end, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 103768976)
  %14 = bitcast i32* %dev.addr.i to i8*
  %15 = bitcast i32* %id.addr.i to i8*
  %16 = ptrtoint i32* %dev.addr.i to i64
  call void @_sym_write_memory(i64 %16, i64 4, i8* null, i1 true)
  store i32 3, i32* %dev.addr.i, align 4
  %17 = ptrtoint i32* %id.addr.i to i64
  call void @_sym_write_memory(i64 %17, i64 4, i8* null, i1 true)
  store i32 3, i32* %id.addr.i, align 4
  %18 = ptrtoint i32* %id.addr.i to i64, !dbg !191
  %19 = call i8* @_sym_read_memory(i64 %18, i64 4, i1 true), !dbg !191
  %20 = load i32, i32* %id.addr.i, align 4, !dbg !191
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* %19, i1 true), !dbg !193
  store i32 %20, i32* @global_id, align 4, !dbg !193
  %21 = ptrtoint i32* %dev.addr.i to i64, !dbg !194
  %22 = call i8* @_sym_read_memory(i64 %21, i64 4, i1 true), !dbg !194
  %23 = load i32, i32* %dev.addr.i, align 4, !dbg !194
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* %22, i1 true), !dbg !195
  store i32 %23, i32* @global_dev, align 4, !dbg !195
  %24 = bitcast i32* %dev.addr.i to i8*, !dbg !196
  %25 = bitcast i32* %id.addr.i to i8*, !dbg !196
  %26 = bitcast i32* %dev.addr.i1 to i8*
  %27 = bitcast i32* %id.addr.i2 to i8*
  %28 = ptrtoint i32* %dev.addr.i1 to i64
  call void @_sym_write_memory(i64 %28, i64 4, i8* null, i1 true)
  store i32 3, i32* %dev.addr.i1, align 4
  %29 = ptrtoint i32* %id.addr.i2 to i64
  call void @_sym_write_memory(i64 %29, i64 4, i8* null, i1 true)
  store i32 3, i32* %id.addr.i2, align 4
  %30 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i1 true), !dbg !197
  %31 = load i32, i32* @global_dev, align 4, !dbg !197
  %32 = ptrtoint i32* %dev.addr.i1 to i64, !dbg !199
  %33 = call i8* @_sym_read_memory(i64 %32, i64 4, i1 true), !dbg !199
  %34 = load i32, i32* %dev.addr.i1, align 4, !dbg !199
  %35 = icmp eq i8* null, %30, !dbg !200
  %36 = icmp eq i8* null, %33, !dbg !200
  %37 = and i1 %35, %36, !dbg !200
  br i1 %37, label %if.end3.split.split, label %if.end3.split, !dbg !200

if.end3.split:                                    ; preds = %if.end3
  br i1 %35, label %38, label %41, !dbg !200

38:                                               ; preds = %if.end3.split
  %39 = zext i32 %31 to i64, !dbg !200
  %40 = call i8* @_sym_build_integer(i64 %39, i8 32), !dbg !200
  br label %41, !dbg !200

41:                                               ; preds = %38, %if.end3.split
  %42 = phi i8* [ %30, %if.end3.split ], [ %40, %38 ], !dbg !200
  br i1 %36, label %43, label %46, !dbg !200

43:                                               ; preds = %41
  %44 = zext i32 %34 to i64, !dbg !200
  %45 = call i8* @_sym_build_integer(i64 %44, i8 32), !dbg !200
  br label %46, !dbg !200

46:                                               ; preds = %43, %41
  %47 = phi i8* [ %33, %41 ], [ %45, %43 ], !dbg !200
  %48 = call i8* @_sym_build_not_equal(i8* %42, i8* %47), !dbg !200
  br label %if.end3.split.split, !dbg !200

if.end3.split.split:                              ; preds = %46, %if.end3
  %49 = phi i8* [ null, %if.end3 ], [ %48, %46 ], !dbg !200
  %cmp.i = icmp ne i32 %31, %34, !dbg !200
  %50 = icmp eq i8* null, %49, !dbg !201
  br i1 %50, label %if.end3.split.split.split.split, label %if.end3.split.split.split, !dbg !201

if.end3.split.split.split:                        ; preds = %if.end3.split.split
  call void @_sym_push_path_constraint_schedule(i8* %49, i1 %cmp.i, i64 103913904, i32 8, i32 3, i32 196), !dbg !201
  br label %if.end3.split.split.split.split, !dbg !201

if.end3.split.split.split.split:                  ; preds = %if.end3.split.split.split, %if.end3.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !201

if.then.i:                                        ; preds = %if.end3.split.split.split.split
  call void @_sym_notify_basic_block(i64 103903984), !dbg !202
  br label %if.end.i, !dbg !202

if.end.i:                                         ; preds = %if.then.i, %if.end3.split.split.split.split
  call void @_sym_notify_basic_block(i64 103747536), !dbg !203
  %51 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !203
  %52 = load i32, i32* @irq, align 4, !dbg !203
  %53 = icmp eq i8* null, %51, !dbg !204
  br i1 %53, label %if.end.i.split.split, label %if.end.i.split, !dbg !204

if.end.i.split:                                   ; preds = %if.end.i
  %54 = call i8* @_sym_build_integer(i64 4294967295, i8 32), !dbg !204
  %55 = call i8* @_sym_build_signed_greater_than(i8* %51, i8* %54), !dbg !204
  br label %if.end.i.split.split, !dbg !204

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %56 = phi i8* [ null, %if.end.i ], [ %55, %if.end.i.split ], !dbg !204
  %cmp1.i = icmp sgt i32 %52, -1, !dbg !204
  %57 = icmp eq i8* null, %56, !dbg !205
  br i1 %57, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !205

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %56, i1 %cmp1.i, i64 103914448, i32 9, i32 3, i32 199), !dbg !205
  br label %if.end.i.split.split.split.split, !dbg !205

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %pca_isa_probe.exit, !dbg !205

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103914688), !dbg !206
  %58 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i1 true), !dbg !206
  %59 = load i32, i32* @global_id, align 4, !dbg !206
  %60 = ptrtoint i32* %id.addr.i2 to i64, !dbg !207
  %61 = call i8* @_sym_read_memory(i64 %60, i64 4, i1 true), !dbg !207
  %62 = load i32, i32* %id.addr.i2, align 4, !dbg !207
  %63 = icmp eq i8* null, %58, !dbg !208
  %64 = icmp eq i8* null, %61, !dbg !208
  %65 = and i1 %63, %64, !dbg !208
  br i1 %65, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !208

if.then2.i.split:                                 ; preds = %if.then2.i
  br i1 %63, label %66, label %69, !dbg !208

66:                                               ; preds = %if.then2.i.split
  %67 = zext i32 %59 to i64, !dbg !208
  %68 = call i8* @_sym_build_integer(i64 %67, i8 32), !dbg !208
  br label %69, !dbg !208

69:                                               ; preds = %66, %if.then2.i.split
  %70 = phi i8* [ %58, %if.then2.i.split ], [ %68, %66 ], !dbg !208
  br i1 %64, label %71, label %74, !dbg !208

71:                                               ; preds = %69
  %72 = zext i32 %62 to i64, !dbg !208
  %73 = call i8* @_sym_build_integer(i64 %72, i8 32), !dbg !208
  br label %74, !dbg !208

74:                                               ; preds = %71, %69
  %75 = phi i8* [ %61, %69 ], [ %73, %71 ], !dbg !208
  %76 = call i8* @_sym_build_not_equal(i8* %70, i8* %75), !dbg !208
  br label %if.then2.i.split.split, !dbg !208

if.then2.i.split.split:                           ; preds = %74, %if.then2.i
  %77 = phi i8* [ null, %if.then2.i ], [ %76, %74 ], !dbg !208
  %cmp3.i = icmp ne i32 %59, %62, !dbg !208
  %78 = icmp eq i8* null, %77, !dbg !209
  br i1 %78, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !209

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %77, i1 %cmp3.i, i64 103915280, i32 10, i32 3, i32 200), !dbg !209
  br label %if.then2.i.split.split.split.split, !dbg !209

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  br i1 %cmp3.i, label %if.then4.i, label %if.end5.i, !dbg !209

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103903744), !dbg !210
  br label %if.end5.i, !dbg !210

if.end5.i:                                        ; preds = %if.then4.i, %if.then2.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103915360), !dbg !211
  br label %pca_isa_probe.exit, !dbg !211

pca_isa_probe.exit:                               ; preds = %if.end5.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103778656), !dbg !212
  %79 = bitcast i32* %dev.addr.i1 to i8*, !dbg !212
  %80 = bitcast i32* %id.addr.i2 to i8*, !dbg !212
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !213
  store i32 -1, i32* @global_id, align 4, !dbg !213
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !215
  store i32 -1, i32* @global_dev, align 4, !dbg !215
  %81 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !216
  %82 = load i32, i32* @cnt3, align 4, !dbg !216
  %83 = icmp eq i8* null, %81, !dbg !216
  br i1 %83, label %pca_isa_probe.exit.split.split, label %pca_isa_probe.exit.split, !dbg !216

pca_isa_probe.exit.split:                         ; preds = %pca_isa_probe.exit
  %84 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !216
  %85 = call i8* @_sym_build_add(i8* %81, i8* %84), !dbg !216
  br label %pca_isa_probe.exit.split.split, !dbg !216

pca_isa_probe.exit.split.split:                   ; preds = %pca_isa_probe.exit.split, %pca_isa_probe.exit
  %86 = phi i8* [ null, %pca_isa_probe.exit ], [ %85, %pca_isa_probe.exit.split ], !dbg !216
  %inc = add nsw i32 %82, 1, !dbg !216
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %86, i1 true), !dbg !216
  store i32 %inc, i32* @cnt3, align 4, !dbg !216
  ret void, !dbg !217
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @req4() #0 !dbg !218 {
entry:
  call void @_sym_notify_basic_block(i64 103772512), !dbg !219
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !219
  store i32 -1, i32* @irq, align 4, !dbg !219
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !220
  %1 = load i32, i32* @irq, align 4, !dbg !220
  %2 = icmp eq i8* null, %0, !dbg !222
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !222

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 4294967295, i8 32), !dbg !222
  %4 = call i8* @_sym_build_equal(i8* %0, i8* %3), !dbg !222
  br label %entry.split.split, !dbg !222

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !222
  %cmp = icmp eq i32 %1, -1, !dbg !222
  %6 = icmp eq i8* null, %5, !dbg !223
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !223

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 103774496, i32 11, i32 4, i32 341), !dbg !223
  br label %entry.split.split.split.split, !dbg !223

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.end3, !dbg !223

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 103773104), !dbg !224
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i1 true), !dbg !224
  %8 = load i32, i32* @test_global_condition3, align 4, !dbg !224
  %9 = icmp eq i8* null, %7, !dbg !227
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !227

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !227
  %11 = call i8* @_sym_build_equal(i8* %7, i8* %10), !dbg !227
  br label %if.then.split.split, !dbg !227

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !227
  %cmp1 = icmp eq i32 %8, 1, !dbg !227
  %13 = icmp eq i8* null, %12, !dbg !228
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !228

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %cmp1, i64 103775072, i32 12, i32 4, i32 342), !dbg !228
  br label %if.then.split.split.split.split, !dbg !228

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %cmp1, label %if.then2, label %if.end, !dbg !228

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 103773184), !dbg !229
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i8* null, i1 true), !dbg !229
  store i32 17, i32* @test_global_var1, align 4, !dbg !229
  br label %if.end, !dbg !230

if.end:                                           ; preds = %if.then2, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 103773264), !dbg !231
  br label %if.end3, !dbg !231

if.end3:                                          ; preds = %if.end, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 103773344), !dbg !232
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !232
  %15 = load i32, i32* @cnt4, align 4, !dbg !232
  %16 = icmp eq i8* null, %14, !dbg !232
  br i1 %16, label %if.end3.split.split, label %if.end3.split, !dbg !232

if.end3.split:                                    ; preds = %if.end3
  %17 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !232
  %18 = call i8* @_sym_build_add(i8* %14, i8* %17), !dbg !232
  br label %if.end3.split.split, !dbg !232

if.end3.split.split:                              ; preds = %if.end3.split, %if.end3
  %19 = phi i8* [ null, %if.end3 ], [ %18, %if.end3.split ], !dbg !232
  %inc = add nsw i32 %15, 1, !dbg !232
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %19, i1 true), !dbg !232
  store i32 %inc, i32* @cnt4, align 4, !dbg !232
  ret void, !dbg !233
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !234 {
entry:
  call void @_sym_notify_basic_block(i64 103776208), !dbg !235
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i8* null, i1 true), !dbg !235
  store i32 1, i32* @test_global_condition1, align 4, !dbg !235
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i8* null, i1 true), !dbg !236
  store i32 1, i32* @test_global_condition2, align 4, !dbg !236
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i8* null, i1 true), !dbg !237
  store i32 1, i32* @test_global_condition3, align 4, !dbg !237
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i8* null, i1 true), !dbg !238
  store i32 1, i32* @test_global_condition4, align 4, !dbg !238
  ret void, !dbg !239
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @main_isr() #0 !dbg !240 {
entry:
  call void @_sym_notify_basic_block(i64 103779856)
  %reader1.i = alloca i32, align 4
  %reader2.i = alloca i32, align 4
  %reader3.i = alloca i32, align 4
  %reader4.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i8* null, i1 true), !dbg !241
  store i32 1, i32* @test_global_condition1, align 4, !dbg !241
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i8* null, i1 true), !dbg !242
  store i32 1, i32* @test_global_condition2, align 4, !dbg !242
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i8* null, i1 true), !dbg !243
  store i32 1, i32* @test_global_condition3, align 4, !dbg !243
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i8* null, i1 true), !dbg !244
  store i32 1, i32* @test_global_condition4, align 4, !dbg !244
  %0 = bitcast i32* %reader1.i to i8*, !dbg !245
  %1 = bitcast i32* %reader2.i to i8*, !dbg !245
  %2 = bitcast i32* %reader3.i to i8*, !dbg !245
  %3 = bitcast i32* %reader4.i to i8*, !dbg !245
  %4 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i1 true), !dbg !247
  %5 = load i32, i32* @test_global_condition1, align 4, !dbg !247
  %6 = icmp eq i8* null, %4, !dbg !248
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !248

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !248
  %8 = call i8* @_sym_build_equal(i8* %4, i8* %7), !dbg !248
  br label %entry.split.split, !dbg !248

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !248
  %cmp.i = icmp eq i32 %5, 1, !dbg !248
  %10 = icmp eq i8* null, %9, !dbg !249
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !249

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %cmp.i, i64 103874784, i32 13, i32 0, i32 291), !dbg !249
  br label %entry.split.split.split.split, !dbg !249

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !249

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 103755136), !dbg !250
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !250
  %12 = load i32, i32* @test_global_var1, align 4, !dbg !250
  %13 = ptrtoint i32* %reader1.i to i64, !dbg !251
  call void @_sym_write_memory(i64 %13, i64 4, i8* %11, i1 true), !dbg !251
  store i32 %12, i32* %reader1.i, align 4, !dbg !251
  br label %if.end.i, !dbg !252

if.end.i:                                         ; preds = %if.then.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 103890256), !dbg !253
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i1 true), !dbg !253
  %15 = load i32, i32* @test_global_condition2, align 4, !dbg !253
  %16 = icmp eq i8* null, %14, !dbg !254
  br i1 %16, label %if.end.i.split.split, label %if.end.i.split, !dbg !254

if.end.i.split:                                   ; preds = %if.end.i
  %17 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !254
  %18 = call i8* @_sym_build_equal(i8* %14, i8* %17), !dbg !254
  br label %if.end.i.split.split, !dbg !254

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %19 = phi i8* [ null, %if.end.i ], [ %18, %if.end.i.split ], !dbg !254
  %cmp1.i = icmp eq i32 %15, 1, !dbg !254
  %20 = icmp eq i8* null, %19, !dbg !255
  br i1 %20, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !255

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %19, i1 %cmp1.i, i64 103875680, i32 14, i32 0, i32 292), !dbg !255
  br label %if.end.i.split.split.split.split, !dbg !255

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %JudgeCondi.exit, !dbg !255

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103754640), !dbg !256
  %21 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !256
  %22 = load i32, i32* @test_global_var1, align 4, !dbg !256
  %23 = ptrtoint i32* %reader2.i to i64, !dbg !257
  call void @_sym_write_memory(i64 %23, i64 4, i8* %21, i1 true), !dbg !257
  store i32 %22, i32* %reader2.i, align 4, !dbg !257
  br label %JudgeCondi.exit, !dbg !258

JudgeCondi.exit:                                  ; preds = %if.then2.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 103881232), !dbg !259
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !259
  %25 = load i32, i32* @test_global_var2, align 4, !dbg !259
  %26 = ptrtoint i32* %reader3.i to i64, !dbg !260
  call void @_sym_write_memory(i64 %26, i64 4, i8* %24, i1 true), !dbg !260
  store i32 %25, i32* %reader3.i, align 4, !dbg !260
  %27 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !261
  %28 = load i32, i32* @test_global_var2, align 4, !dbg !261
  %29 = ptrtoint i32* %reader4.i to i64, !dbg !262
  call void @_sym_write_memory(i64 %29, i64 4, i8* %27, i1 true), !dbg !262
  store i32 %28, i32* %reader4.i, align 4, !dbg !262
  %30 = bitcast i32* %reader1.i to i8*, !dbg !263
  %31 = bitcast i32* %reader2.i to i8*, !dbg !263
  %32 = bitcast i32* %reader3.i to i8*, !dbg !263
  %33 = bitcast i32* %reader4.i to i8*, !dbg !263
  ret void, !dbg !264
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !265 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 1, i32* @test_global_condition1, align 4, !dbg !268
  store i32 1, i32* @test_global_condition2, align 4, !dbg !269
  store i32 1, i32* @test_global_condition3, align 4, !dbg !270
  store i32 1, i32* @test_global_condition4, align 4, !dbg !271
  call void @JudgeCondi(), !dbg !272
  ret i32 0, !dbg !273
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
  store i32 0, i32* @global_dev, align 4
  store i32 0, i32* @irq, align 4
  store i32 0, i32* @global_id, align 4
  store i32 0, i32* @test_global_condition1, align 4
  store i32 0, i32* @test_global_var1, align 4
  store i32 0, i32* @test_global_condition2, align 4
  store i32 0, i32* @test_global_var2, align 4
  store i32 0, i32* @test_global_var3, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @test_global_condition4, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @test_global_condition3, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @global_clock, align 4
  store i32 0, i32* @cnt5, align 4
  store i32 0, i32* @cnt6, align 4
  ret void
}

declare void @__dd4av_assert_fail__(i32, i32)

attributes #0 = { noinline nounwind optnone uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { argmemonly nofree nosync nounwind willreturn }
attributes #3 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!39, !40, !41}
!llvm.ident = !{!42}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "global_dev", scope: !2, file: !3, line: 192, type: !8, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "i2c_pca_isa_1.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AV_NI/i2c_pca_isa_1")
!4 = !{}
!5 = !{!6, !9, !11, !0, !13, !15, !17, !19, !21, !23, !25, !27, !29, !31, !33, !35, !37}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression())
!7 = distinct !DIGlobalVariable(name: "global_clock", scope: !2, file: !3, line: 189, type: !8, isLocal: false, isDefinition: true)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "irq", scope: !2, file: !3, line: 190, type: !8, isLocal: false, isDefinition: true)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "global_id", scope: !2, file: !3, line: 191, type: !8, isLocal: false, isDefinition: true)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 275, type: !8, isLocal: false, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 275, type: !8, isLocal: false, isDefinition: true)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 275, type: !8, isLocal: false, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "cnt4", scope: !2, file: !3, line: 275, type: !8, isLocal: false, isDefinition: true)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(name: "cnt5", scope: !2, file: !3, line: 275, type: !8, isLocal: false, isDefinition: true)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "cnt6", scope: !2, file: !3, line: 275, type: !8, isLocal: false, isDefinition: true)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "test_global_var1", scope: !2, file: !3, line: 277, type: !8, isLocal: false, isDefinition: true)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(name: "test_global_var2", scope: !2, file: !3, line: 278, type: !8, isLocal: false, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(name: "test_global_var3", scope: !2, file: !3, line: 279, type: !8, isLocal: false, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "test_global_condition1", scope: !2, file: !3, line: 280, type: !8, isLocal: false, isDefinition: true)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "test_global_condition2", scope: !2, file: !3, line: 281, type: !8, isLocal: false, isDefinition: true)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "test_global_condition3", scope: !2, file: !3, line: 282, type: !8, isLocal: false, isDefinition: true)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "test_global_condition4", scope: !2, file: !3, line: 283, type: !8, isLocal: false, isDefinition: true)
!39 = !{i32 7, !"Dwarf Version", i32 4}
!40 = !{i32 2, !"Debug Info Version", i32 3}
!41 = !{i32 1, !"wchar_size", i32 4}
!42 = !{!"clang version 12.0.1"}
!43 = distinct !DISubprogram(name: "pca_isa_probe", scope: !3, file: !3, line: 195, type: !44, scopeLine: 195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!44 = !DISubroutineType(types: !45)
!45 = !{null, !8, !8}
!46 = !DILocalVariable(name: "dev", arg: 1, scope: !43, file: !3, line: 195, type: !8)
!47 = !DILocation(line: 195, column: 24, scope: !43)
!48 = !DILocalVariable(name: "id", arg: 2, scope: !43, file: !3, line: 195, type: !8)
!49 = !DILocation(line: 195, column: 33, scope: !43)
!50 = !DILocation(line: 196, column: 9, scope: !51)
!51 = distinct !DILexicalBlock(scope: !43, file: !3, line: 196, column: 9)
!52 = !DILocation(line: 196, column: 23, scope: !51)
!53 = !DILocation(line: 196, column: 20, scope: !51)
!54 = !DILocation(line: 196, column: 9, scope: !43)
!55 = !DILocation(line: 198, column: 5, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !3, line: 196, column: 28)
!57 = !DILocation(line: 199, column: 9, scope: !58)
!58 = distinct !DILexicalBlock(scope: !43, file: !3, line: 199, column: 9)
!59 = !DILocation(line: 199, column: 13, scope: !58)
!60 = !DILocation(line: 199, column: 9, scope: !43)
!61 = !DILocation(line: 200, column: 13, scope: !62)
!62 = distinct !DILexicalBlock(scope: !63, file: !3, line: 200, column: 13)
!63 = distinct !DILexicalBlock(scope: !58, file: !3, line: 199, column: 19)
!64 = !DILocation(line: 200, column: 26, scope: !62)
!65 = !DILocation(line: 200, column: 23, scope: !62)
!66 = !DILocation(line: 200, column: 13, scope: !63)
!67 = !DILocation(line: 202, column: 9, scope: !68)
!68 = distinct !DILexicalBlock(scope: !62, file: !3, line: 200, column: 30)
!69 = !DILocation(line: 203, column: 5, scope: !63)
!70 = !DILocation(line: 204, column: 1, scope: !43)
!71 = distinct !DISubprogram(name: "pca_isa_init", scope: !3, file: !3, line: 230, type: !44, scopeLine: 230, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!72 = !DILocalVariable(name: "dev", arg: 1, scope: !71, file: !3, line: 230, type: !8)
!73 = !DILocation(line: 230, column: 23, scope: !71)
!74 = !DILocalVariable(name: "id", arg: 2, scope: !71, file: !3, line: 230, type: !8)
!75 = !DILocation(line: 230, column: 32, scope: !71)
!76 = !DILocation(line: 231, column: 17, scope: !71)
!77 = !DILocation(line: 231, column: 15, scope: !71)
!78 = !DILocation(line: 232, column: 18, scope: !71)
!79 = !DILocation(line: 232, column: 16, scope: !71)
!80 = !DILocation(line: 233, column: 1, scope: !71)
!81 = distinct !DISubprogram(name: "pca_isa_exit", scope: !3, file: !3, line: 235, type: !82, scopeLine: 235, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!82 = !DISubroutineType(types: !83)
!83 = !{null}
!84 = !DILocation(line: 236, column: 15, scope: !81)
!85 = !DILocation(line: 237, column: 16, scope: !81)
!86 = !DILocation(line: 238, column: 1, scope: !81)
!87 = distinct !DISubprogram(name: "JudgeCondi", scope: !3, file: !3, line: 287, type: !82, scopeLine: 287, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!88 = !DILocalVariable(name: "reader1", scope: !87, file: !3, line: 288, type: !8)
!89 = !DILocation(line: 288, column: 7, scope: !87)
!90 = !DILocalVariable(name: "reader2", scope: !87, file: !3, line: 288, type: !8)
!91 = !DILocation(line: 288, column: 16, scope: !87)
!92 = !DILocalVariable(name: "reader3", scope: !87, file: !3, line: 289, type: !8)
!93 = !DILocation(line: 289, column: 7, scope: !87)
!94 = !DILocalVariable(name: "reader4", scope: !87, file: !3, line: 289, type: !8)
!95 = !DILocation(line: 289, column: 16, scope: !87)
!96 = !DILocation(line: 291, column: 7, scope: !97)
!97 = distinct !DILexicalBlock(scope: !87, file: !3, line: 291, column: 7)
!98 = !DILocation(line: 291, column: 30, scope: !97)
!99 = !DILocation(line: 291, column: 7, scope: !87)
!100 = !DILocation(line: 291, column: 46, scope: !97)
!101 = !DILocation(line: 291, column: 44, scope: !97)
!102 = !DILocation(line: 291, column: 36, scope: !97)
!103 = !DILocation(line: 292, column: 7, scope: !104)
!104 = distinct !DILexicalBlock(scope: !87, file: !3, line: 292, column: 7)
!105 = !DILocation(line: 292, column: 30, scope: !104)
!106 = !DILocation(line: 292, column: 7, scope: !87)
!107 = !DILocation(line: 292, column: 46, scope: !104)
!108 = !DILocation(line: 292, column: 44, scope: !104)
!109 = !DILocation(line: 292, column: 36, scope: !104)
!110 = !DILocation(line: 294, column: 13, scope: !87)
!111 = !DILocation(line: 294, column: 11, scope: !87)
!112 = !DILocation(line: 295, column: 13, scope: !87)
!113 = !DILocation(line: 295, column: 11, scope: !87)
!114 = !DILocation(line: 296, column: 1, scope: !87)
!115 = distinct !DISubprogram(name: "req1", scope: !3, file: !3, line: 299, type: !82, scopeLine: 300, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!116 = !DILocation(line: 302, column: 21, scope: !115)
!117 = !DILocation(line: 303, column: 13, scope: !115)
!118 = !DILocation(line: 231, column: 17, scope: !71, inlinedAt: !119)
!119 = distinct !DILocation(line: 304, column: 9, scope: !115)
!120 = !DILocation(line: 231, column: 15, scope: !71, inlinedAt: !119)
!121 = !DILocation(line: 232, column: 18, scope: !71, inlinedAt: !119)
!122 = !DILocation(line: 232, column: 16, scope: !71, inlinedAt: !119)
!123 = !DILocation(line: 233, column: 1, scope: !71, inlinedAt: !119)
!124 = !DILocation(line: 196, column: 9, scope: !51, inlinedAt: !125)
!125 = distinct !DILocation(line: 305, column: 9, scope: !115)
!126 = !DILocation(line: 196, column: 23, scope: !51, inlinedAt: !125)
!127 = !DILocation(line: 196, column: 20, scope: !51, inlinedAt: !125)
!128 = !DILocation(line: 196, column: 9, scope: !43, inlinedAt: !125)
!129 = !DILocation(line: 198, column: 5, scope: !56, inlinedAt: !125)
!130 = !DILocation(line: 199, column: 9, scope: !58, inlinedAt: !125)
!131 = !DILocation(line: 199, column: 13, scope: !58, inlinedAt: !125)
!132 = !DILocation(line: 199, column: 9, scope: !43, inlinedAt: !125)
!133 = !DILocation(line: 200, column: 13, scope: !62, inlinedAt: !125)
!134 = !DILocation(line: 200, column: 26, scope: !62, inlinedAt: !125)
!135 = !DILocation(line: 200, column: 23, scope: !62, inlinedAt: !125)
!136 = !DILocation(line: 200, column: 13, scope: !63, inlinedAt: !125)
!137 = !DILocation(line: 202, column: 9, scope: !68, inlinedAt: !125)
!138 = !DILocation(line: 203, column: 5, scope: !63, inlinedAt: !125)
!139 = !DILocation(line: 204, column: 1, scope: !43, inlinedAt: !125)
!140 = !DILocation(line: 236, column: 15, scope: !81, inlinedAt: !141)
!141 = distinct !DILocation(line: 306, column: 9, scope: !115)
!142 = !DILocation(line: 237, column: 16, scope: !81, inlinedAt: !141)
!143 = !DILocation(line: 307, column: 13, scope: !115)
!144 = !DILocation(line: 308, column: 21, scope: !115)
!145 = !DILocation(line: 310, column: 1, scope: !115)
!146 = distinct !DISubprogram(name: "req2", scope: !3, file: !3, line: 312, type: !82, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!147 = !DILocation(line: 314, column: 13, scope: !146)
!148 = !DILocation(line: 231, column: 17, scope: !71, inlinedAt: !149)
!149 = distinct !DILocation(line: 315, column: 9, scope: !146)
!150 = !DILocation(line: 231, column: 15, scope: !71, inlinedAt: !149)
!151 = !DILocation(line: 232, column: 18, scope: !71, inlinedAt: !149)
!152 = !DILocation(line: 232, column: 16, scope: !71, inlinedAt: !149)
!153 = !DILocation(line: 233, column: 1, scope: !71, inlinedAt: !149)
!154 = !DILocation(line: 196, column: 9, scope: !51, inlinedAt: !155)
!155 = distinct !DILocation(line: 316, column: 9, scope: !146)
!156 = !DILocation(line: 196, column: 23, scope: !51, inlinedAt: !155)
!157 = !DILocation(line: 196, column: 20, scope: !51, inlinedAt: !155)
!158 = !DILocation(line: 196, column: 9, scope: !43, inlinedAt: !155)
!159 = !DILocation(line: 198, column: 5, scope: !56, inlinedAt: !155)
!160 = !DILocation(line: 199, column: 9, scope: !58, inlinedAt: !155)
!161 = !DILocation(line: 199, column: 13, scope: !58, inlinedAt: !155)
!162 = !DILocation(line: 199, column: 9, scope: !43, inlinedAt: !155)
!163 = !DILocation(line: 200, column: 13, scope: !62, inlinedAt: !155)
!164 = !DILocation(line: 200, column: 26, scope: !62, inlinedAt: !155)
!165 = !DILocation(line: 200, column: 23, scope: !62, inlinedAt: !155)
!166 = !DILocation(line: 200, column: 13, scope: !63, inlinedAt: !155)
!167 = !DILocation(line: 202, column: 9, scope: !68, inlinedAt: !155)
!168 = !DILocation(line: 203, column: 5, scope: !63, inlinedAt: !155)
!169 = !DILocation(line: 204, column: 1, scope: !43, inlinedAt: !155)
!170 = !DILocation(line: 236, column: 15, scope: !81, inlinedAt: !171)
!171 = distinct !DILocation(line: 317, column: 9, scope: !146)
!172 = !DILocation(line: 237, column: 16, scope: !81, inlinedAt: !171)
!173 = !DILocation(line: 318, column: 13, scope: !146)
!174 = !DILocation(line: 320, column: 13, scope: !146)
!175 = !DILocation(line: 320, column: 11, scope: !146)
!176 = !DILocation(line: 322, column: 1, scope: !146)
!177 = distinct !DISubprogram(name: "req3", scope: !3, file: !3, line: 324, type: !82, scopeLine: 324, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!178 = !DILocation(line: 326, column: 13, scope: !177)
!179 = !DILocation(line: 327, column: 7, scope: !180)
!180 = distinct !DILexicalBlock(scope: !177, file: !3, line: 327, column: 7)
!181 = !DILocation(line: 327, column: 11, scope: !180)
!182 = !DILocation(line: 327, column: 7, scope: !177)
!183 = !DILocation(line: 328, column: 6, scope: !184)
!184 = distinct !DILexicalBlock(scope: !185, file: !3, line: 328, column: 6)
!185 = distinct !DILexicalBlock(scope: !180, file: !3, line: 327, column: 16)
!186 = !DILocation(line: 328, column: 29, scope: !184)
!187 = !DILocation(line: 328, column: 6, scope: !185)
!188 = !DILocation(line: 328, column: 52, scope: !184)
!189 = !DILocation(line: 328, column: 35, scope: !184)
!190 = !DILocation(line: 329, column: 4, scope: !185)
!191 = !DILocation(line: 231, column: 17, scope: !71, inlinedAt: !192)
!192 = distinct !DILocation(line: 330, column: 9, scope: !177)
!193 = !DILocation(line: 231, column: 15, scope: !71, inlinedAt: !192)
!194 = !DILocation(line: 232, column: 18, scope: !71, inlinedAt: !192)
!195 = !DILocation(line: 232, column: 16, scope: !71, inlinedAt: !192)
!196 = !DILocation(line: 233, column: 1, scope: !71, inlinedAt: !192)
!197 = !DILocation(line: 196, column: 9, scope: !51, inlinedAt: !198)
!198 = distinct !DILocation(line: 331, column: 9, scope: !177)
!199 = !DILocation(line: 196, column: 23, scope: !51, inlinedAt: !198)
!200 = !DILocation(line: 196, column: 20, scope: !51, inlinedAt: !198)
!201 = !DILocation(line: 196, column: 9, scope: !43, inlinedAt: !198)
!202 = !DILocation(line: 198, column: 5, scope: !56, inlinedAt: !198)
!203 = !DILocation(line: 199, column: 9, scope: !58, inlinedAt: !198)
!204 = !DILocation(line: 199, column: 13, scope: !58, inlinedAt: !198)
!205 = !DILocation(line: 199, column: 9, scope: !43, inlinedAt: !198)
!206 = !DILocation(line: 200, column: 13, scope: !62, inlinedAt: !198)
!207 = !DILocation(line: 200, column: 26, scope: !62, inlinedAt: !198)
!208 = !DILocation(line: 200, column: 23, scope: !62, inlinedAt: !198)
!209 = !DILocation(line: 200, column: 13, scope: !63, inlinedAt: !198)
!210 = !DILocation(line: 202, column: 9, scope: !68, inlinedAt: !198)
!211 = !DILocation(line: 203, column: 5, scope: !63, inlinedAt: !198)
!212 = !DILocation(line: 204, column: 1, scope: !43, inlinedAt: !198)
!213 = !DILocation(line: 236, column: 15, scope: !81, inlinedAt: !214)
!214 = distinct !DILocation(line: 332, column: 9, scope: !177)
!215 = !DILocation(line: 237, column: 16, scope: !81, inlinedAt: !214)
!216 = !DILocation(line: 333, column: 13, scope: !177)
!217 = !DILocation(line: 336, column: 1, scope: !177)
!218 = distinct !DISubprogram(name: "req4", scope: !3, file: !3, line: 338, type: !82, scopeLine: 338, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!219 = !DILocation(line: 340, column: 13, scope: !218)
!220 = !DILocation(line: 341, column: 7, scope: !221)
!221 = distinct !DILexicalBlock(scope: !218, file: !3, line: 341, column: 7)
!222 = !DILocation(line: 341, column: 11, scope: !221)
!223 = !DILocation(line: 341, column: 7, scope: !218)
!224 = !DILocation(line: 342, column: 6, scope: !225)
!225 = distinct !DILexicalBlock(scope: !226, file: !3, line: 342, column: 6)
!226 = distinct !DILexicalBlock(scope: !221, file: !3, line: 341, column: 17)
!227 = !DILocation(line: 342, column: 29, scope: !225)
!228 = !DILocation(line: 342, column: 6, scope: !226)
!229 = !DILocation(line: 342, column: 52, scope: !225)
!230 = !DILocation(line: 342, column: 35, scope: !225)
!231 = !DILocation(line: 343, column: 4, scope: !226)
!232 = !DILocation(line: 344, column: 13, scope: !218)
!233 = !DILocation(line: 347, column: 1, scope: !218)
!234 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 350, type: !82, scopeLine: 350, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!235 = !DILocation(line: 351, column: 26, scope: !234)
!236 = !DILocation(line: 352, column: 28, scope: !234)
!237 = !DILocation(line: 353, column: 28, scope: !234)
!238 = !DILocation(line: 354, column: 28, scope: !234)
!239 = !DILocation(line: 355, column: 1, scope: !234)
!240 = distinct !DISubprogram(name: "main_isr", scope: !3, file: !3, line: 356, type: !82, scopeLine: 356, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!241 = !DILocation(line: 357, column: 27, scope: !240)
!242 = !DILocation(line: 358, column: 28, scope: !240)
!243 = !DILocation(line: 359, column: 28, scope: !240)
!244 = !DILocation(line: 360, column: 28, scope: !240)
!245 = !DILocation(line: 288, column: 7, scope: !87, inlinedAt: !246)
!246 = distinct !DILocation(line: 361, column: 5, scope: !240)
!247 = !DILocation(line: 291, column: 7, scope: !97, inlinedAt: !246)
!248 = !DILocation(line: 291, column: 30, scope: !97, inlinedAt: !246)
!249 = !DILocation(line: 291, column: 7, scope: !87, inlinedAt: !246)
!250 = !DILocation(line: 291, column: 46, scope: !97, inlinedAt: !246)
!251 = !DILocation(line: 291, column: 44, scope: !97, inlinedAt: !246)
!252 = !DILocation(line: 291, column: 36, scope: !97, inlinedAt: !246)
!253 = !DILocation(line: 292, column: 7, scope: !104, inlinedAt: !246)
!254 = !DILocation(line: 292, column: 30, scope: !104, inlinedAt: !246)
!255 = !DILocation(line: 292, column: 7, scope: !87, inlinedAt: !246)
!256 = !DILocation(line: 292, column: 46, scope: !104, inlinedAt: !246)
!257 = !DILocation(line: 292, column: 44, scope: !104, inlinedAt: !246)
!258 = !DILocation(line: 292, column: 36, scope: !104, inlinedAt: !246)
!259 = !DILocation(line: 294, column: 13, scope: !87, inlinedAt: !246)
!260 = !DILocation(line: 294, column: 11, scope: !87, inlinedAt: !246)
!261 = !DILocation(line: 295, column: 13, scope: !87, inlinedAt: !246)
!262 = !DILocation(line: 295, column: 11, scope: !87, inlinedAt: !246)
!263 = !DILocation(line: 296, column: 1, scope: !87, inlinedAt: !246)
!264 = !DILocation(line: 362, column: 1, scope: !240)
!265 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 363, type: !266, scopeLine: 364, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!266 = !DISubroutineType(types: !267)
!267 = !{!8}
!268 = !DILocation(line: 365, column: 28, scope: !265)
!269 = !DILocation(line: 366, column: 28, scope: !265)
!270 = !DILocation(line: 367, column: 28, scope: !265)
!271 = !DILocation(line: 368, column: 28, scope: !265)
!272 = !DILocation(line: 369, column: 5, scope: !265)
!273 = !DILocation(line: 371, column: 5, scope: !265)
