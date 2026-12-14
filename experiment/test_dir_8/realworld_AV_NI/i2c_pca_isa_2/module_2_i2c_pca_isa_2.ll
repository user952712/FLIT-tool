; ModuleID = 'module_1_i2c_pca_isa_2.ll'
source_filename = "i2c_pca_isa_2.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@global_dev = dso_local global i32 0, align 4, !dbg !0
@irq = dso_local global i32 0, align 4, !dbg !9
@global_id = dso_local global i32 0, align 4, !dbg !11
@test_global_condition1 = dso_local global i32 0, align 4, !dbg !31
@test_global_var1 = dso_local global i32 0, align 4, !dbg !25
@test_global_condition2 = dso_local global i32 0, align 4, !dbg !33
@test_global_var2 = dso_local global i32 0, align 4, !dbg !27
@cnt1 = dso_local global i32 0, align 4, !dbg !13
@cnt2 = dso_local global i32 0, align 4, !dbg !15
@test_global_var3 = dso_local global i32 0, align 4, !dbg !29
@cnt3 = dso_local global i32 0, align 4, !dbg !17
@cnt4 = dso_local global i32 0, align 4, !dbg !19
@cnt5 = dso_local global i32 0, align 4, !dbg !21
@cnt6 = dso_local global i32 0, align 4, !dbg !23
@test_global_condition3 = dso_local global i32 0, align 4, !dbg !35
@test_global_condition4 = dso_local global i32 0, align 4, !dbg !37
@global_clock = dso_local global i32 0, align 4, !dbg !6
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [6 x void ()*] [void ()* @req1, void ()* @req2, void ()* @req3, void ()* @req4, void ()* @req5, void ()* @req6]
@__thread_functions__ = constant void ()** getelementptr inbounds ([6 x void ()*], [6 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 6
@__thread_priorities_internal_array = private constant [6 x i32] [i32 2, i32 3, i32 4, i32 5, i32 6, i32 2]
@__thread_priorities__ = constant i32* getelementptr inbounds ([6 x i32], [6 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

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
  call void @_sym_notify_basic_block(i64 114060992)
  %dev.addr.i = alloca i32, align 4
  %id.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !116
  store i32 1, i32* @irq, align 4, !dbg !116
  %0 = bitcast i32* %dev.addr.i to i8*
  %1 = bitcast i32* %id.addr.i to i8*
  %2 = ptrtoint i32* %dev.addr.i to i64
  call void @_sym_write_memory(i64 %2, i64 4, i8* null, i1 true)
  store i32 1, i32* %dev.addr.i, align 4
  %3 = ptrtoint i32* %id.addr.i to i64
  call void @_sym_write_memory(i64 %3, i64 4, i8* null, i1 true)
  store i32 1, i32* %id.addr.i, align 4
  %4 = ptrtoint i32* %id.addr.i to i64, !dbg !117
  %5 = call i8* @_sym_read_memory(i64 %4, i64 4, i1 true), !dbg !117
  %6 = load i32, i32* %id.addr.i, align 4, !dbg !117
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* %5, i1 true), !dbg !119
  store i32 %6, i32* @global_id, align 4, !dbg !119
  %7 = ptrtoint i32* %dev.addr.i to i64, !dbg !120
  %8 = call i8* @_sym_read_memory(i64 %7, i64 4, i1 true), !dbg !120
  %9 = load i32, i32* %dev.addr.i, align 4, !dbg !120
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* %8, i1 true), !dbg !121
  store i32 %9, i32* @global_dev, align 4, !dbg !121
  %10 = bitcast i32* %dev.addr.i to i8*, !dbg !122
  %11 = bitcast i32* %id.addr.i to i8*, !dbg !122
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !123
  store i32 -1, i32* @global_id, align 4, !dbg !123
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !125
  store i32 -1, i32* @global_dev, align 4, !dbg !125
  %12 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !126
  %13 = load i32, i32* @cnt1, align 4, !dbg !126
  %14 = icmp eq i8* null, %12, !dbg !126
  br i1 %14, label %entry.split.split, label %entry.split, !dbg !126

entry.split:                                      ; preds = %entry
  %15 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !126
  %16 = call i8* @_sym_build_add(i8* %12, i8* %15), !dbg !126
  br label %entry.split.split, !dbg !126

entry.split.split:                                ; preds = %entry.split, %entry
  %17 = phi i8* [ null, %entry ], [ %16, %entry.split ], !dbg !126
  %inc = add nsw i32 %13, 1, !dbg !126
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %17, i1 true), !dbg !126
  store i32 %inc, i32* @cnt1, align 4, !dbg !126
  ret void, !dbg !127
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @req2() #0 !dbg !128 {
entry:
  call void @_sym_notify_basic_block(i64 114062768)
  %dev.addr.i = alloca i32, align 4
  %id.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !129
  store i32 2, i32* @irq, align 4, !dbg !129
  %0 = bitcast i32* %dev.addr.i to i8*
  %1 = bitcast i32* %id.addr.i to i8*
  %2 = ptrtoint i32* %dev.addr.i to i64
  call void @_sym_write_memory(i64 %2, i64 4, i8* null, i1 true)
  store i32 2, i32* %dev.addr.i, align 4
  %3 = ptrtoint i32* %id.addr.i to i64
  call void @_sym_write_memory(i64 %3, i64 4, i8* null, i1 true)
  store i32 2, i32* %id.addr.i, align 4
  %4 = ptrtoint i32* %id.addr.i to i64, !dbg !130
  %5 = call i8* @_sym_read_memory(i64 %4, i64 4, i1 true), !dbg !130
  %6 = load i32, i32* %id.addr.i, align 4, !dbg !130
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* %5, i1 true), !dbg !132
  store i32 %6, i32* @global_id, align 4, !dbg !132
  %7 = ptrtoint i32* %dev.addr.i to i64, !dbg !133
  %8 = call i8* @_sym_read_memory(i64 %7, i64 4, i1 true), !dbg !133
  %9 = load i32, i32* %dev.addr.i, align 4, !dbg !133
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* %8, i1 true), !dbg !134
  store i32 %9, i32* @global_dev, align 4, !dbg !134
  %10 = bitcast i32* %dev.addr.i to i8*, !dbg !135
  %11 = bitcast i32* %id.addr.i to i8*, !dbg !135
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !136
  store i32 -1, i32* @global_id, align 4, !dbg !136
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !138
  store i32 -1, i32* @global_dev, align 4, !dbg !138
  %12 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !139
  %13 = load i32, i32* @cnt2, align 4, !dbg !139
  %14 = icmp eq i8* null, %12, !dbg !139
  br i1 %14, label %entry.split.split, label %entry.split, !dbg !139

entry.split:                                      ; preds = %entry
  %15 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !139
  %16 = call i8* @_sym_build_add(i8* %12, i8* %15), !dbg !139
  br label %entry.split.split, !dbg !139

entry.split.split:                                ; preds = %entry.split, %entry
  %17 = phi i8* [ null, %entry ], [ %16, %entry.split ], !dbg !139
  %inc = add nsw i32 %13, 1, !dbg !139
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %17, i1 true), !dbg !139
  store i32 %inc, i32* @cnt2, align 4, !dbg !139
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !140
  %19 = load i32, i32* @irq, align 4, !dbg !140
  %20 = icmp eq i8* null, %18, !dbg !142
  br i1 %20, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !142

entry.split.split.split:                          ; preds = %entry.split.split
  %21 = call i8* @_sym_build_integer(i64 2, i8 32), !dbg !142
  %22 = call i8* @_sym_build_equal(i8* %18, i8* %21), !dbg !142
  br label %entry.split.split.split.split, !dbg !142

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %23 = phi i8* [ null, %entry.split.split ], [ %22, %entry.split.split.split ], !dbg !142
  %cmp = icmp eq i32 %19, 2, !dbg !142
  %24 = icmp eq i8* null, %23, !dbg !143
  br i1 %24, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !143

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %23, i1 %cmp, i64 114065184, i32 0, i32 1, i32 313), !dbg !143
  br label %entry.split.split.split.split.split.split, !dbg !143

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !143

if.then:                                          ; preds = %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114063152), !dbg !144
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i8* null, i1 true), !dbg !144
  store i32 51, i32* @test_global_var3, align 4, !dbg !144
  br label %if.end, !dbg !146

if.end:                                           ; preds = %if.then, %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114063232), !dbg !147
  ret void, !dbg !147
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @req3() #0 !dbg !148 {
entry:
  call void @_sym_notify_basic_block(i64 114065712)
  %dev.addr.i = alloca i32, align 4
  %id.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !149
  store i32 3, i32* @irq, align 4, !dbg !149
  %0 = bitcast i32* %dev.addr.i to i8*
  %1 = bitcast i32* %id.addr.i to i8*
  %2 = ptrtoint i32* %dev.addr.i to i64
  call void @_sym_write_memory(i64 %2, i64 4, i8* null, i1 true)
  store i32 3, i32* %dev.addr.i, align 4
  %3 = ptrtoint i32* %id.addr.i to i64
  call void @_sym_write_memory(i64 %3, i64 4, i8* null, i1 true)
  store i32 3, i32* %id.addr.i, align 4
  %4 = ptrtoint i32* %id.addr.i to i64, !dbg !150
  %5 = call i8* @_sym_read_memory(i64 %4, i64 4, i1 true), !dbg !150
  %6 = load i32, i32* %id.addr.i, align 4, !dbg !150
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* %5, i1 true), !dbg !152
  store i32 %6, i32* @global_id, align 4, !dbg !152
  %7 = ptrtoint i32* %dev.addr.i to i64, !dbg !153
  %8 = call i8* @_sym_read_memory(i64 %7, i64 4, i1 true), !dbg !153
  %9 = load i32, i32* %dev.addr.i, align 4, !dbg !153
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* %8, i1 true), !dbg !154
  store i32 %9, i32* @global_dev, align 4, !dbg !154
  %10 = bitcast i32* %dev.addr.i to i8*, !dbg !155
  %11 = bitcast i32* %id.addr.i to i8*, !dbg !155
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !156
  store i32 -1, i32* @global_id, align 4, !dbg !156
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !158
  store i32 -1, i32* @global_dev, align 4, !dbg !158
  %12 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !159
  %13 = load i32, i32* @cnt3, align 4, !dbg !159
  %14 = icmp eq i8* null, %12, !dbg !159
  br i1 %14, label %entry.split.split, label %entry.split, !dbg !159

entry.split:                                      ; preds = %entry
  %15 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !159
  %16 = call i8* @_sym_build_add(i8* %12, i8* %15), !dbg !159
  br label %entry.split.split, !dbg !159

entry.split.split:                                ; preds = %entry.split, %entry
  %17 = phi i8* [ null, %entry ], [ %16, %entry.split ], !dbg !159
  %inc = add nsw i32 %13, 1, !dbg !159
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %17, i1 true), !dbg !159
  store i32 %inc, i32* @cnt3, align 4, !dbg !159
  ret void, !dbg !160
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @req4() #0 !dbg !161 {
entry:
  call void @_sym_notify_basic_block(i64 114067488)
  %dev.addr.i = alloca i32, align 4
  %id.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !162
  store i32 0, i32* @irq, align 4, !dbg !162
  %0 = bitcast i32* %dev.addr.i to i8*
  %1 = bitcast i32* %id.addr.i to i8*
  %2 = ptrtoint i32* %dev.addr.i to i64
  call void @_sym_write_memory(i64 %2, i64 4, i8* null, i1 true)
  store i32 4, i32* %dev.addr.i, align 4
  %3 = ptrtoint i32* %id.addr.i to i64
  call void @_sym_write_memory(i64 %3, i64 4, i8* null, i1 true)
  store i32 4, i32* %id.addr.i, align 4
  %4 = ptrtoint i32* %id.addr.i to i64, !dbg !163
  %5 = call i8* @_sym_read_memory(i64 %4, i64 4, i1 true), !dbg !163
  %6 = load i32, i32* %id.addr.i, align 4, !dbg !163
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* %5, i1 true), !dbg !165
  store i32 %6, i32* @global_id, align 4, !dbg !165
  %7 = ptrtoint i32* %dev.addr.i to i64, !dbg !166
  %8 = call i8* @_sym_read_memory(i64 %7, i64 4, i1 true), !dbg !166
  %9 = load i32, i32* %dev.addr.i, align 4, !dbg !166
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* %8, i1 true), !dbg !167
  store i32 %9, i32* @global_dev, align 4, !dbg !167
  %10 = bitcast i32* %dev.addr.i to i8*, !dbg !168
  %11 = bitcast i32* %id.addr.i to i8*, !dbg !168
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !169
  store i32 -1, i32* @global_id, align 4, !dbg !169
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !171
  store i32 -1, i32* @global_dev, align 4, !dbg !171
  %12 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !172
  %13 = load i32, i32* @cnt4, align 4, !dbg !172
  %14 = icmp eq i8* null, %12, !dbg !172
  br i1 %14, label %entry.split.split, label %entry.split, !dbg !172

entry.split:                                      ; preds = %entry
  %15 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !172
  %16 = call i8* @_sym_build_add(i8* %12, i8* %15), !dbg !172
  br label %entry.split.split, !dbg !172

entry.split.split:                                ; preds = %entry.split, %entry
  %17 = phi i8* [ null, %entry ], [ %16, %entry.split ], !dbg !172
  %inc = add nsw i32 %13, 1, !dbg !172
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %17, i1 true), !dbg !172
  store i32 %inc, i32* @cnt4, align 4, !dbg !172
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !173
  %19 = load i32, i32* @irq, align 4, !dbg !173
  %20 = icmp eq i8* null, %18, !dbg !175
  br i1 %20, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !175

entry.split.split.split:                          ; preds = %entry.split.split
  %21 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !175
  %22 = call i8* @_sym_build_equal(i8* %18, i8* %21), !dbg !175
  br label %entry.split.split.split.split, !dbg !175

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %23 = phi i8* [ null, %entry.split.split ], [ %22, %entry.split.split.split ], !dbg !175
  %cmp = icmp eq i32 %19, 0, !dbg !175
  %24 = icmp eq i8* null, %23, !dbg !176
  br i1 %24, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !176

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %23, i1 %cmp, i64 114070208, i32 1, i32 3, i32 336), !dbg !176
  br label %entry.split.split.split.split.split.split, !dbg !176

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  br i1 %cmp, label %if.then, label %if.end3, !dbg !176

if.then:                                          ; preds = %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114067872), !dbg !177
  %25 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i1 true), !dbg !177
  %26 = load i32, i32* @test_global_condition2, align 4, !dbg !177
  %27 = icmp eq i8* null, %25, !dbg !180
  br i1 %27, label %if.then.split.split, label %if.then.split, !dbg !180

if.then.split:                                    ; preds = %if.then
  %28 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !180
  %29 = call i8* @_sym_build_equal(i8* %25, i8* %28), !dbg !180
  br label %if.then.split.split, !dbg !180

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %30 = phi i8* [ null, %if.then ], [ %29, %if.then.split ], !dbg !180
  %cmp1 = icmp eq i32 %26, 0, !dbg !180
  %31 = icmp eq i8* null, %30, !dbg !181
  br i1 %31, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !181

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %30, i1 %cmp1, i64 114070784, i32 2, i32 3, i32 337), !dbg !181
  br label %if.then.split.split.split.split, !dbg !181

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %cmp1, label %if.then2, label %if.end, !dbg !181

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 114067952), !dbg !182
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i8* null, i1 true), !dbg !182
  store i32 34, i32* @test_global_var2, align 4, !dbg !182
  br label %if.end, !dbg !184

if.end:                                           ; preds = %if.then2, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 114068032), !dbg !185
  br label %if.end3, !dbg !185

if.end3:                                          ; preds = %if.end, %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114068112), !dbg !186
  ret void, !dbg !186
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @req5() #0 !dbg !187 {
entry:
  call void @_sym_notify_basic_block(i64 114071472)
  %dev.addr.i1 = alloca i32, align 4
  %id.addr.i2 = alloca i32, align 4
  %dev.addr.i = alloca i32, align 4
  %id.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !188
  store i32 0, i32* @irq, align 4, !dbg !188
  %0 = bitcast i32* %dev.addr.i to i8*
  %1 = bitcast i32* %id.addr.i to i8*
  %2 = ptrtoint i32* %dev.addr.i to i64
  call void @_sym_write_memory(i64 %2, i64 4, i8* null, i1 true)
  store i32 5, i32* %dev.addr.i, align 4
  %3 = ptrtoint i32* %id.addr.i to i64
  call void @_sym_write_memory(i64 %3, i64 4, i8* null, i1 true)
  store i32 5, i32* %id.addr.i, align 4
  %4 = ptrtoint i32* %id.addr.i to i64, !dbg !189
  %5 = call i8* @_sym_read_memory(i64 %4, i64 4, i1 true), !dbg !189
  %6 = load i32, i32* %id.addr.i, align 4, !dbg !189
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* %5, i1 true), !dbg !191
  store i32 %6, i32* @global_id, align 4, !dbg !191
  %7 = ptrtoint i32* %dev.addr.i to i64, !dbg !192
  %8 = call i8* @_sym_read_memory(i64 %7, i64 4, i1 true), !dbg !192
  %9 = load i32, i32* %dev.addr.i, align 4, !dbg !192
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* %8, i1 true), !dbg !193
  store i32 %9, i32* @global_dev, align 4, !dbg !193
  %10 = bitcast i32* %dev.addr.i to i8*, !dbg !194
  %11 = bitcast i32* %id.addr.i to i8*, !dbg !194
  %12 = bitcast i32* %dev.addr.i1 to i8*
  %13 = bitcast i32* %id.addr.i2 to i8*
  %14 = ptrtoint i32* %dev.addr.i1 to i64
  call void @_sym_write_memory(i64 %14, i64 4, i8* null, i1 true)
  store i32 5, i32* %dev.addr.i1, align 4
  %15 = ptrtoint i32* %id.addr.i2 to i64
  call void @_sym_write_memory(i64 %15, i64 4, i8* null, i1 true)
  store i32 5, i32* %id.addr.i2, align 4
  %16 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i1 true), !dbg !195
  %17 = load i32, i32* @global_dev, align 4, !dbg !195
  %18 = ptrtoint i32* %dev.addr.i1 to i64, !dbg !197
  %19 = call i8* @_sym_read_memory(i64 %18, i64 4, i1 true), !dbg !197
  %20 = load i32, i32* %dev.addr.i1, align 4, !dbg !197
  %21 = icmp eq i8* null, %16, !dbg !198
  %22 = icmp eq i8* null, %19, !dbg !198
  %23 = and i1 %21, %22, !dbg !198
  br i1 %23, label %entry.split.split, label %entry.split, !dbg !198

entry.split:                                      ; preds = %entry
  br i1 %21, label %24, label %27, !dbg !198

24:                                               ; preds = %entry.split
  %25 = zext i32 %17 to i64, !dbg !198
  %26 = call i8* @_sym_build_integer(i64 %25, i8 32), !dbg !198
  br label %27, !dbg !198

27:                                               ; preds = %24, %entry.split
  %28 = phi i8* [ %16, %entry.split ], [ %26, %24 ], !dbg !198
  br i1 %22, label %29, label %32, !dbg !198

29:                                               ; preds = %27
  %30 = zext i32 %20 to i64, !dbg !198
  %31 = call i8* @_sym_build_integer(i64 %30, i8 32), !dbg !198
  br label %32, !dbg !198

32:                                               ; preds = %29, %27
  %33 = phi i8* [ %19, %27 ], [ %31, %29 ], !dbg !198
  %34 = call i8* @_sym_build_not_equal(i8* %28, i8* %33), !dbg !198
  br label %entry.split.split, !dbg !198

entry.split.split:                                ; preds = %32, %entry
  %35 = phi i8* [ null, %entry ], [ %34, %32 ], !dbg !198
  %cmp.i = icmp ne i32 %17, %20, !dbg !198
  %36 = icmp eq i8* null, %35, !dbg !199
  br i1 %36, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !199

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %35, i1 %cmp.i, i64 114176608, i32 3, i32 4, i32 196), !dbg !199
  br label %entry.split.split.split.split, !dbg !199

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !199

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 114212384), !dbg !200
  br label %if.end.i, !dbg !200

if.end.i:                                         ; preds = %if.then.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 114182896), !dbg !201
  %37 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !201
  %38 = load i32, i32* @irq, align 4, !dbg !201
  %39 = icmp eq i8* null, %37, !dbg !202
  br i1 %39, label %if.end.i.split.split, label %if.end.i.split, !dbg !202

if.end.i.split:                                   ; preds = %if.end.i
  %40 = call i8* @_sym_build_integer(i64 4294967295, i8 32), !dbg !202
  %41 = call i8* @_sym_build_signed_greater_than(i8* %37, i8* %40), !dbg !202
  br label %if.end.i.split.split, !dbg !202

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %42 = phi i8* [ null, %if.end.i ], [ %41, %if.end.i.split ], !dbg !202
  %cmp1.i = icmp sgt i32 %38, -1, !dbg !202
  %43 = icmp eq i8* null, %42, !dbg !203
  br i1 %43, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !203

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %42, i1 %cmp1.i, i64 114210944, i32 4, i32 4, i32 199), !dbg !203
  br label %if.end.i.split.split.split.split, !dbg !203

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %pca_isa_probe.exit, !dbg !203

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 114211232), !dbg !204
  %44 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i1 true), !dbg !204
  %45 = load i32, i32* @global_id, align 4, !dbg !204
  %46 = ptrtoint i32* %id.addr.i2 to i64, !dbg !205
  %47 = call i8* @_sym_read_memory(i64 %46, i64 4, i1 true), !dbg !205
  %48 = load i32, i32* %id.addr.i2, align 4, !dbg !205
  %49 = icmp eq i8* null, %44, !dbg !206
  %50 = icmp eq i8* null, %47, !dbg !206
  %51 = and i1 %49, %50, !dbg !206
  br i1 %51, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !206

if.then2.i.split:                                 ; preds = %if.then2.i
  br i1 %49, label %52, label %55, !dbg !206

52:                                               ; preds = %if.then2.i.split
  %53 = zext i32 %45 to i64, !dbg !206
  %54 = call i8* @_sym_build_integer(i64 %53, i8 32), !dbg !206
  br label %55, !dbg !206

55:                                               ; preds = %52, %if.then2.i.split
  %56 = phi i8* [ %44, %if.then2.i.split ], [ %54, %52 ], !dbg !206
  br i1 %50, label %57, label %60, !dbg !206

57:                                               ; preds = %55
  %58 = zext i32 %48 to i64, !dbg !206
  %59 = call i8* @_sym_build_integer(i64 %58, i8 32), !dbg !206
  br label %60, !dbg !206

60:                                               ; preds = %57, %55
  %61 = phi i8* [ %47, %55 ], [ %59, %57 ], !dbg !206
  %62 = call i8* @_sym_build_not_equal(i8* %56, i8* %61), !dbg !206
  br label %if.then2.i.split.split, !dbg !206

if.then2.i.split.split:                           ; preds = %60, %if.then2.i
  %63 = phi i8* [ null, %if.then2.i ], [ %62, %60 ], !dbg !206
  %cmp3.i = icmp ne i32 %45, %48, !dbg !206
  %64 = icmp eq i8* null, %63, !dbg !207
  br i1 %64, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !207

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %63, i1 %cmp3.i, i64 114211824, i32 5, i32 4, i32 200), !dbg !207
  br label %if.then2.i.split.split.split.split, !dbg !207

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  br i1 %cmp3.i, label %if.then4.i, label %if.end5.i, !dbg !207

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 114212144), !dbg !208
  br label %if.end5.i, !dbg !208

if.end5.i:                                        ; preds = %if.then4.i, %if.then2.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 114211904), !dbg !209
  br label %pca_isa_probe.exit, !dbg !209

pca_isa_probe.exit:                               ; preds = %if.end5.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 114201024), !dbg !210
  %65 = bitcast i32* %dev.addr.i1 to i8*, !dbg !210
  %66 = bitcast i32* %id.addr.i2 to i8*, !dbg !210
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_id to i64), i64 4, i8* null, i1 true), !dbg !211
  store i32 -1, i32* @global_id, align 4, !dbg !211
  call void @_sym_write_memory(i64 ptrtoint (i32* @global_dev to i64), i64 4, i8* null, i1 true), !dbg !213
  store i32 -1, i32* @global_dev, align 4, !dbg !213
  %67 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i1 true), !dbg !214
  %68 = load i32, i32* @cnt5, align 4, !dbg !214
  %69 = icmp eq i8* null, %67, !dbg !214
  br i1 %69, label %pca_isa_probe.exit.split.split, label %pca_isa_probe.exit.split, !dbg !214

pca_isa_probe.exit.split:                         ; preds = %pca_isa_probe.exit
  %70 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !214
  %71 = call i8* @_sym_build_add(i8* %67, i8* %70), !dbg !214
  br label %pca_isa_probe.exit.split.split, !dbg !214

pca_isa_probe.exit.split.split:                   ; preds = %pca_isa_probe.exit.split, %pca_isa_probe.exit
  %72 = phi i8* [ null, %pca_isa_probe.exit ], [ %71, %pca_isa_probe.exit.split ], !dbg !214
  %inc = add nsw i32 %68, 1, !dbg !214
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i8* %72, i1 true), !dbg !214
  store i32 %inc, i32* @cnt5, align 4, !dbg !214
  %73 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i1 true), !dbg !215
  %74 = load i32, i32* @irq, align 4, !dbg !215
  %75 = icmp eq i8* null, %73, !dbg !217
  br i1 %75, label %pca_isa_probe.exit.split.split.split.split, label %pca_isa_probe.exit.split.split.split, !dbg !217

pca_isa_probe.exit.split.split.split:             ; preds = %pca_isa_probe.exit.split.split
  %76 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !217
  %77 = call i8* @_sym_build_equal(i8* %73, i8* %76), !dbg !217
  br label %pca_isa_probe.exit.split.split.split.split, !dbg !217

pca_isa_probe.exit.split.split.split.split:       ; preds = %pca_isa_probe.exit.split.split.split, %pca_isa_probe.exit.split.split
  %78 = phi i8* [ null, %pca_isa_probe.exit.split.split ], [ %77, %pca_isa_probe.exit.split.split.split ], !dbg !217
  %cmp = icmp eq i32 %74, 0, !dbg !217
  %79 = icmp eq i8* null, %78, !dbg !218
  br i1 %79, label %pca_isa_probe.exit.split.split.split.split.split.split, label %pca_isa_probe.exit.split.split.split.split.split, !dbg !218

pca_isa_probe.exit.split.split.split.split.split: ; preds = %pca_isa_probe.exit.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %78, i1 %cmp, i64 114074672, i32 6, i32 4, i32 352), !dbg !218
  br label %pca_isa_probe.exit.split.split.split.split.split.split, !dbg !218

pca_isa_probe.exit.split.split.split.split.split.split: ; preds = %pca_isa_probe.exit.split.split.split.split.split, %pca_isa_probe.exit.split.split.split.split
  br i1 %cmp, label %if.then, label %if.end3, !dbg !218

if.then:                                          ; preds = %pca_isa_probe.exit.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114072064), !dbg !219
  %80 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i1 true), !dbg !219
  %81 = load i32, i32* @test_global_condition1, align 4, !dbg !219
  %82 = icmp eq i8* null, %80, !dbg !222
  br i1 %82, label %if.then.split.split, label %if.then.split, !dbg !222

if.then.split:                                    ; preds = %if.then
  %83 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !222
  %84 = call i8* @_sym_build_equal(i8* %80, i8* %83), !dbg !222
  br label %if.then.split.split, !dbg !222

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %85 = phi i8* [ null, %if.then ], [ %84, %if.then.split ], !dbg !222
  %cmp1 = icmp eq i32 %81, 1, !dbg !222
  %86 = icmp eq i8* null, %85, !dbg !223
  br i1 %86, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !223

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %85, i1 %cmp1, i64 114075248, i32 7, i32 4, i32 353), !dbg !223
  br label %if.then.split.split.split.split, !dbg !223

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %cmp1, label %if.then2, label %if.end, !dbg !223

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 114072144), !dbg !224
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i8* null, i1 true), !dbg !224
  store i32 17, i32* @test_global_var1, align 4, !dbg !224
  br label %if.end, !dbg !226

if.end:                                           ; preds = %if.then2, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 114072224), !dbg !227
  br label %if.end3, !dbg !227

if.end3:                                          ; preds = %if.end, %pca_isa_probe.exit.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114072304), !dbg !228
  ret void, !dbg !228
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @req6() #0 !dbg !229 {
entry:
  call void @_sym_notify_basic_block(i64 114078000)
  %reader1.i = alloca i32, align 4
  %reader2.i = alloca i32, align 4
  %reader3.i = alloca i32, align 4
  %reader4.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @irq to i64), i64 4, i8* null, i1 true), !dbg !230
  store i32 -1, i32* @irq, align 4, !dbg !230
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt6 to i64), i64 4, i1 true), !dbg !231
  %1 = load i32, i32* @cnt6, align 4, !dbg !231
  %2 = icmp eq i8* null, %0, !dbg !231
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !231

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !231
  %4 = call i8* @_sym_build_add(i8* %0, i8* %3), !dbg !231
  br label %entry.split.split, !dbg !231

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !231
  %inc = add nsw i32 %1, 1, !dbg !231
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt6 to i64), i64 4, i8* %5, i1 true), !dbg !231
  store i32 %inc, i32* @cnt6, align 4, !dbg !231
  %6 = bitcast i32* %reader1.i to i8*, !dbg !232
  %7 = bitcast i32* %reader2.i to i8*, !dbg !232
  %8 = bitcast i32* %reader3.i to i8*, !dbg !232
  %9 = bitcast i32* %reader4.i to i8*, !dbg !232
  %10 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i1 true), !dbg !234
  %11 = load i32, i32* @test_global_condition1, align 4, !dbg !234
  %12 = icmp eq i8* null, %10, !dbg !235
  br i1 %12, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !235

entry.split.split.split:                          ; preds = %entry.split.split
  %13 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !235
  %14 = call i8* @_sym_build_equal(i8* %10, i8* %13), !dbg !235
  br label %entry.split.split.split.split, !dbg !235

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  %15 = phi i8* [ null, %entry.split.split ], [ %14, %entry.split.split.split ], !dbg !235
  %cmp.i = icmp eq i32 %11, 1, !dbg !235
  %16 = icmp eq i8* null, %15, !dbg !236
  br i1 %16, label %entry.split.split.split.split.split.split, label %entry.split.split.split.split.split, !dbg !236

entry.split.split.split.split.split:              ; preds = %entry.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %15, i1 %cmp.i, i64 114203968, i32 8, i32 5, i32 289), !dbg !236
  br label %entry.split.split.split.split.split.split, !dbg !236

entry.split.split.split.split.split.split:        ; preds = %entry.split.split.split.split.split, %entry.split.split.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !236

if.then.i:                                        ; preds = %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114205728), !dbg !237
  %17 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !237
  %18 = load i32, i32* @test_global_var1, align 4, !dbg !237
  %19 = ptrtoint i32* %reader1.i to i64, !dbg !238
  call void @_sym_write_memory(i64 %19, i64 4, i8* %17, i1 true), !dbg !238
  store i32 %18, i32* %reader1.i, align 4, !dbg !238
  br label %if.end.i, !dbg !239

if.end.i:                                         ; preds = %if.then.i, %entry.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 114176768), !dbg !240
  %20 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i1 true), !dbg !240
  %21 = load i32, i32* @test_global_condition2, align 4, !dbg !240
  %22 = icmp eq i8* null, %20, !dbg !241
  br i1 %22, label %if.end.i.split.split, label %if.end.i.split, !dbg !241

if.end.i.split:                                   ; preds = %if.end.i
  %23 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !241
  %24 = call i8* @_sym_build_equal(i8* %20, i8* %23), !dbg !241
  br label %if.end.i.split.split, !dbg !241

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %25 = phi i8* [ null, %if.end.i ], [ %24, %if.end.i.split ], !dbg !241
  %cmp1.i = icmp eq i32 %21, 1, !dbg !241
  %26 = icmp eq i8* null, %25, !dbg !242
  br i1 %26, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !242

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %25, i1 %cmp1.i, i64 114204480, i32 9, i32 5, i32 290), !dbg !242
  br label %if.end.i.split.split.split.split, !dbg !242

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %JudgeCondi.exit, !dbg !242

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 114205232), !dbg !243
  %27 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !243
  %28 = load i32, i32* @test_global_var1, align 4, !dbg !243
  %29 = ptrtoint i32* %reader2.i to i64, !dbg !244
  call void @_sym_write_memory(i64 %29, i64 4, i8* %27, i1 true), !dbg !244
  store i32 %28, i32* %reader2.i, align 4, !dbg !244
  br label %JudgeCondi.exit, !dbg !245

JudgeCondi.exit:                                  ; preds = %if.then2.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 114077712), !dbg !246
  %30 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !246
  %31 = load i32, i32* @test_global_var2, align 4, !dbg !246
  %32 = ptrtoint i32* %reader3.i to i64, !dbg !247
  call void @_sym_write_memory(i64 %32, i64 4, i8* %30, i1 true), !dbg !247
  store i32 %31, i32* %reader3.i, align 4, !dbg !247
  %33 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !248
  %34 = load i32, i32* @test_global_var2, align 4, !dbg !248
  %35 = ptrtoint i32* %reader4.i to i64, !dbg !249
  call void @_sym_write_memory(i64 %35, i64 4, i8* %33, i1 true), !dbg !249
  store i32 %34, i32* %reader4.i, align 4, !dbg !249
  %36 = bitcast i32* %reader1.i to i8*, !dbg !250
  %37 = bitcast i32* %reader2.i to i8*, !dbg !250
  %38 = bitcast i32* %reader3.i to i8*, !dbg !250
  %39 = bitcast i32* %reader4.i to i8*, !dbg !250
  ret void, !dbg !251
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !252 {
entry:
  call void @_sym_notify_basic_block(i64 114079632), !dbg !253
  ret void, !dbg !253
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @main_isr() #0 !dbg !254 {
entry:
  store i32 1, i32* @test_global_condition1, align 4, !dbg !255
  store i32 1, i32* @test_global_condition2, align 4, !dbg !256
  store i32 1, i32* @test_global_condition3, align 4, !dbg !257
  store i32 1, i32* @test_global_condition4, align 4, !dbg !258
  ret void, !dbg !259
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !260 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 1, i32* @test_global_condition1, align 4, !dbg !263
  store i32 1, i32* @test_global_condition2, align 4, !dbg !264
  store i32 1, i32* @test_global_condition3, align 4, !dbg !265
  store i32 1, i32* @test_global_condition4, align 4, !dbg !266
  ret i32 0, !dbg !267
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
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @test_global_var3, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @cnt5, align 4
  store i32 0, i32* @cnt6, align 4
  store i32 0, i32* @test_global_condition3, align 4
  store i32 0, i32* @test_global_condition4, align 4
  store i32 0, i32* @global_clock, align 4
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
!3 = !DIFile(filename: "i2c_pca_isa_2.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AV_NI/i2c_pca_isa_2")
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
!14 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 274, type: !8, isLocal: false, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 274, type: !8, isLocal: false, isDefinition: true)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 274, type: !8, isLocal: false, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "cnt4", scope: !2, file: !3, line: 274, type: !8, isLocal: false, isDefinition: true)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(name: "cnt5", scope: !2, file: !3, line: 274, type: !8, isLocal: false, isDefinition: true)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "cnt6", scope: !2, file: !3, line: 274, type: !8, isLocal: false, isDefinition: true)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "test_global_var1", scope: !2, file: !3, line: 275, type: !8, isLocal: false, isDefinition: true)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(name: "test_global_var2", scope: !2, file: !3, line: 276, type: !8, isLocal: false, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(name: "test_global_var3", scope: !2, file: !3, line: 277, type: !8, isLocal: false, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "test_global_condition1", scope: !2, file: !3, line: 278, type: !8, isLocal: false, isDefinition: true)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "test_global_condition2", scope: !2, file: !3, line: 279, type: !8, isLocal: false, isDefinition: true)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "test_global_condition3", scope: !2, file: !3, line: 280, type: !8, isLocal: false, isDefinition: true)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "test_global_condition4", scope: !2, file: !3, line: 281, type: !8, isLocal: false, isDefinition: true)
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
!87 = distinct !DISubprogram(name: "JudgeCondi", scope: !3, file: !3, line: 285, type: !82, scopeLine: 285, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!88 = !DILocalVariable(name: "reader1", scope: !87, file: !3, line: 286, type: !8)
!89 = !DILocation(line: 286, column: 7, scope: !87)
!90 = !DILocalVariable(name: "reader2", scope: !87, file: !3, line: 286, type: !8)
!91 = !DILocation(line: 286, column: 16, scope: !87)
!92 = !DILocalVariable(name: "reader3", scope: !87, file: !3, line: 287, type: !8)
!93 = !DILocation(line: 287, column: 7, scope: !87)
!94 = !DILocalVariable(name: "reader4", scope: !87, file: !3, line: 287, type: !8)
!95 = !DILocation(line: 287, column: 16, scope: !87)
!96 = !DILocation(line: 289, column: 7, scope: !97)
!97 = distinct !DILexicalBlock(scope: !87, file: !3, line: 289, column: 7)
!98 = !DILocation(line: 289, column: 30, scope: !97)
!99 = !DILocation(line: 289, column: 7, scope: !87)
!100 = !DILocation(line: 289, column: 46, scope: !97)
!101 = !DILocation(line: 289, column: 44, scope: !97)
!102 = !DILocation(line: 289, column: 36, scope: !97)
!103 = !DILocation(line: 290, column: 7, scope: !104)
!104 = distinct !DILexicalBlock(scope: !87, file: !3, line: 290, column: 7)
!105 = !DILocation(line: 290, column: 30, scope: !104)
!106 = !DILocation(line: 290, column: 7, scope: !87)
!107 = !DILocation(line: 290, column: 46, scope: !104)
!108 = !DILocation(line: 290, column: 44, scope: !104)
!109 = !DILocation(line: 290, column: 36, scope: !104)
!110 = !DILocation(line: 292, column: 13, scope: !87)
!111 = !DILocation(line: 292, column: 11, scope: !87)
!112 = !DILocation(line: 293, column: 13, scope: !87)
!113 = !DILocation(line: 293, column: 11, scope: !87)
!114 = !DILocation(line: 294, column: 1, scope: !87)
!115 = distinct !DISubprogram(name: "req1", scope: !3, file: !3, line: 296, type: !82, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!116 = !DILocation(line: 298, column: 13, scope: !115)
!117 = !DILocation(line: 231, column: 17, scope: !71, inlinedAt: !118)
!118 = distinct !DILocation(line: 299, column: 9, scope: !115)
!119 = !DILocation(line: 231, column: 15, scope: !71, inlinedAt: !118)
!120 = !DILocation(line: 232, column: 18, scope: !71, inlinedAt: !118)
!121 = !DILocation(line: 232, column: 16, scope: !71, inlinedAt: !118)
!122 = !DILocation(line: 233, column: 1, scope: !71, inlinedAt: !118)
!123 = !DILocation(line: 236, column: 15, scope: !81, inlinedAt: !124)
!124 = distinct !DILocation(line: 301, column: 9, scope: !115)
!125 = !DILocation(line: 237, column: 16, scope: !81, inlinedAt: !124)
!126 = !DILocation(line: 302, column: 13, scope: !115)
!127 = !DILocation(line: 304, column: 1, scope: !115)
!128 = distinct !DISubprogram(name: "req2", scope: !3, file: !3, line: 306, type: !82, scopeLine: 306, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!129 = !DILocation(line: 308, column: 13, scope: !128)
!130 = !DILocation(line: 231, column: 17, scope: !71, inlinedAt: !131)
!131 = distinct !DILocation(line: 309, column: 9, scope: !128)
!132 = !DILocation(line: 231, column: 15, scope: !71, inlinedAt: !131)
!133 = !DILocation(line: 232, column: 18, scope: !71, inlinedAt: !131)
!134 = !DILocation(line: 232, column: 16, scope: !71, inlinedAt: !131)
!135 = !DILocation(line: 233, column: 1, scope: !71, inlinedAt: !131)
!136 = !DILocation(line: 236, column: 15, scope: !81, inlinedAt: !137)
!137 = distinct !DILocation(line: 311, column: 9, scope: !128)
!138 = !DILocation(line: 237, column: 16, scope: !81, inlinedAt: !137)
!139 = !DILocation(line: 312, column: 13, scope: !128)
!140 = !DILocation(line: 313, column: 7, scope: !141)
!141 = distinct !DILexicalBlock(scope: !128, file: !3, line: 313, column: 7)
!142 = !DILocation(line: 313, column: 11, scope: !141)
!143 = !DILocation(line: 313, column: 7, scope: !128)
!144 = !DILocation(line: 314, column: 20, scope: !145)
!145 = distinct !DILexicalBlock(scope: !141, file: !3, line: 313, column: 16)
!146 = !DILocation(line: 315, column: 4, scope: !145)
!147 = !DILocation(line: 317, column: 1, scope: !128)
!148 = distinct !DISubprogram(name: "req3", scope: !3, file: !3, line: 319, type: !82, scopeLine: 319, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!149 = !DILocation(line: 321, column: 13, scope: !148)
!150 = !DILocation(line: 231, column: 17, scope: !71, inlinedAt: !151)
!151 = distinct !DILocation(line: 322, column: 9, scope: !148)
!152 = !DILocation(line: 231, column: 15, scope: !71, inlinedAt: !151)
!153 = !DILocation(line: 232, column: 18, scope: !71, inlinedAt: !151)
!154 = !DILocation(line: 232, column: 16, scope: !71, inlinedAt: !151)
!155 = !DILocation(line: 233, column: 1, scope: !71, inlinedAt: !151)
!156 = !DILocation(line: 236, column: 15, scope: !81, inlinedAt: !157)
!157 = distinct !DILocation(line: 324, column: 9, scope: !148)
!158 = !DILocation(line: 237, column: 16, scope: !81, inlinedAt: !157)
!159 = !DILocation(line: 325, column: 13, scope: !148)
!160 = !DILocation(line: 327, column: 1, scope: !148)
!161 = distinct !DISubprogram(name: "req4", scope: !3, file: !3, line: 329, type: !82, scopeLine: 329, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!162 = !DILocation(line: 331, column: 13, scope: !161)
!163 = !DILocation(line: 231, column: 17, scope: !71, inlinedAt: !164)
!164 = distinct !DILocation(line: 332, column: 9, scope: !161)
!165 = !DILocation(line: 231, column: 15, scope: !71, inlinedAt: !164)
!166 = !DILocation(line: 232, column: 18, scope: !71, inlinedAt: !164)
!167 = !DILocation(line: 232, column: 16, scope: !71, inlinedAt: !164)
!168 = !DILocation(line: 233, column: 1, scope: !71, inlinedAt: !164)
!169 = !DILocation(line: 236, column: 15, scope: !81, inlinedAt: !170)
!170 = distinct !DILocation(line: 334, column: 9, scope: !161)
!171 = !DILocation(line: 237, column: 16, scope: !81, inlinedAt: !170)
!172 = !DILocation(line: 335, column: 13, scope: !161)
!173 = !DILocation(line: 336, column: 7, scope: !174)
!174 = distinct !DILexicalBlock(scope: !161, file: !3, line: 336, column: 7)
!175 = !DILocation(line: 336, column: 11, scope: !174)
!176 = !DILocation(line: 336, column: 7, scope: !161)
!177 = !DILocation(line: 337, column: 6, scope: !178)
!178 = distinct !DILexicalBlock(scope: !179, file: !3, line: 337, column: 6)
!179 = distinct !DILexicalBlock(scope: !174, file: !3, line: 336, column: 16)
!180 = !DILocation(line: 337, column: 29, scope: !178)
!181 = !DILocation(line: 337, column: 6, scope: !179)
!182 = !DILocation(line: 338, column: 21, scope: !183)
!183 = distinct !DILexicalBlock(scope: !178, file: !3, line: 337, column: 34)
!184 = !DILocation(line: 339, column: 3, scope: !183)
!185 = !DILocation(line: 340, column: 4, scope: !179)
!186 = !DILocation(line: 343, column: 1, scope: !161)
!187 = distinct !DISubprogram(name: "req5", scope: !3, file: !3, line: 345, type: !82, scopeLine: 345, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!188 = !DILocation(line: 347, column: 13, scope: !187)
!189 = !DILocation(line: 231, column: 17, scope: !71, inlinedAt: !190)
!190 = distinct !DILocation(line: 348, column: 9, scope: !187)
!191 = !DILocation(line: 231, column: 15, scope: !71, inlinedAt: !190)
!192 = !DILocation(line: 232, column: 18, scope: !71, inlinedAt: !190)
!193 = !DILocation(line: 232, column: 16, scope: !71, inlinedAt: !190)
!194 = !DILocation(line: 233, column: 1, scope: !71, inlinedAt: !190)
!195 = !DILocation(line: 196, column: 9, scope: !51, inlinedAt: !196)
!196 = distinct !DILocation(line: 349, column: 9, scope: !187)
!197 = !DILocation(line: 196, column: 23, scope: !51, inlinedAt: !196)
!198 = !DILocation(line: 196, column: 20, scope: !51, inlinedAt: !196)
!199 = !DILocation(line: 196, column: 9, scope: !43, inlinedAt: !196)
!200 = !DILocation(line: 198, column: 5, scope: !56, inlinedAt: !196)
!201 = !DILocation(line: 199, column: 9, scope: !58, inlinedAt: !196)
!202 = !DILocation(line: 199, column: 13, scope: !58, inlinedAt: !196)
!203 = !DILocation(line: 199, column: 9, scope: !43, inlinedAt: !196)
!204 = !DILocation(line: 200, column: 13, scope: !62, inlinedAt: !196)
!205 = !DILocation(line: 200, column: 26, scope: !62, inlinedAt: !196)
!206 = !DILocation(line: 200, column: 23, scope: !62, inlinedAt: !196)
!207 = !DILocation(line: 200, column: 13, scope: !63, inlinedAt: !196)
!208 = !DILocation(line: 202, column: 9, scope: !68, inlinedAt: !196)
!209 = !DILocation(line: 203, column: 5, scope: !63, inlinedAt: !196)
!210 = !DILocation(line: 204, column: 1, scope: !43, inlinedAt: !196)
!211 = !DILocation(line: 236, column: 15, scope: !81, inlinedAt: !212)
!212 = distinct !DILocation(line: 350, column: 9, scope: !187)
!213 = !DILocation(line: 237, column: 16, scope: !81, inlinedAt: !212)
!214 = !DILocation(line: 351, column: 13, scope: !187)
!215 = !DILocation(line: 352, column: 7, scope: !216)
!216 = distinct !DILexicalBlock(scope: !187, file: !3, line: 352, column: 7)
!217 = !DILocation(line: 352, column: 11, scope: !216)
!218 = !DILocation(line: 352, column: 7, scope: !187)
!219 = !DILocation(line: 353, column: 6, scope: !220)
!220 = distinct !DILexicalBlock(scope: !221, file: !3, line: 353, column: 6)
!221 = distinct !DILexicalBlock(scope: !216, file: !3, line: 352, column: 16)
!222 = !DILocation(line: 353, column: 29, scope: !220)
!223 = !DILocation(line: 353, column: 6, scope: !221)
!224 = !DILocation(line: 354, column: 21, scope: !225)
!225 = distinct !DILexicalBlock(scope: !220, file: !3, line: 353, column: 34)
!226 = !DILocation(line: 355, column: 3, scope: !225)
!227 = !DILocation(line: 356, column: 4, scope: !221)
!228 = !DILocation(line: 358, column: 1, scope: !187)
!229 = distinct !DISubprogram(name: "req6", scope: !3, file: !3, line: 360, type: !82, scopeLine: 360, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!230 = !DILocation(line: 362, column: 13, scope: !229)
!231 = !DILocation(line: 363, column: 13, scope: !229)
!232 = !DILocation(line: 286, column: 7, scope: !87, inlinedAt: !233)
!233 = distinct !DILocation(line: 364, column: 4, scope: !229)
!234 = !DILocation(line: 289, column: 7, scope: !97, inlinedAt: !233)
!235 = !DILocation(line: 289, column: 30, scope: !97, inlinedAt: !233)
!236 = !DILocation(line: 289, column: 7, scope: !87, inlinedAt: !233)
!237 = !DILocation(line: 289, column: 46, scope: !97, inlinedAt: !233)
!238 = !DILocation(line: 289, column: 44, scope: !97, inlinedAt: !233)
!239 = !DILocation(line: 289, column: 36, scope: !97, inlinedAt: !233)
!240 = !DILocation(line: 290, column: 7, scope: !104, inlinedAt: !233)
!241 = !DILocation(line: 290, column: 30, scope: !104, inlinedAt: !233)
!242 = !DILocation(line: 290, column: 7, scope: !87, inlinedAt: !233)
!243 = !DILocation(line: 290, column: 46, scope: !104, inlinedAt: !233)
!244 = !DILocation(line: 290, column: 44, scope: !104, inlinedAt: !233)
!245 = !DILocation(line: 290, column: 36, scope: !104, inlinedAt: !233)
!246 = !DILocation(line: 292, column: 13, scope: !87, inlinedAt: !233)
!247 = !DILocation(line: 292, column: 11, scope: !87, inlinedAt: !233)
!248 = !DILocation(line: 293, column: 13, scope: !87, inlinedAt: !233)
!249 = !DILocation(line: 293, column: 11, scope: !87, inlinedAt: !233)
!250 = !DILocation(line: 294, column: 1, scope: !87, inlinedAt: !233)
!251 = !DILocation(line: 366, column: 1, scope: !229)
!252 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 367, type: !82, scopeLine: 367, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!253 = !DILocation(line: 369, column: 1, scope: !252)
!254 = distinct !DISubprogram(name: "main_isr", scope: !3, file: !3, line: 370, type: !82, scopeLine: 370, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!255 = !DILocation(line: 371, column: 25, scope: !254)
!256 = !DILocation(line: 372, column: 28, scope: !254)
!257 = !DILocation(line: 373, column: 28, scope: !254)
!258 = !DILocation(line: 374, column: 28, scope: !254)
!259 = !DILocation(line: 375, column: 1, scope: !254)
!260 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 376, type: !261, scopeLine: 377, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!261 = !DISubroutineType(types: !262)
!262 = !{!8}
!263 = !DILocation(line: 378, column: 28, scope: !260)
!264 = !DILocation(line: 379, column: 28, scope: !260)
!265 = !DILocation(line: 380, column: 28, scope: !260)
!266 = !DILocation(line: 381, column: 28, scope: !260)
!267 = !DILocation(line: 382, column: 5, scope: !260)
