; ModuleID = 'module_2_wdt_pci_1.ll'
source_filename = "wdt_pci_1.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@heartbeat = dso_local global i32 60, align 4, !dbg !0
@nowayout = dso_local global i32 0, align 4, !dbg !8
@wdtpci_lock = dso_local global i32 0, align 4, !dbg !23
@wdt_dc_port = dso_local global i8 0, align 1, !dbg !13
@wd_heartbeat = dso_local global i32 0, align 4, !dbg !31
@expect_close = dso_local global i32 0, align 4, !dbg !25
@wdtpci_write_buf = dso_local global i8 0, align 1, !dbg !11
@open_sem = dso_local global i32 0, align 4, !dbg !20
@test_global_condition1 = dso_local global i32 0, align 4, !dbg !58
@test_global_var1 = dso_local global i32 0, align 4, !dbg !52
@test_global_condition2 = dso_local global i32 0, align 4, !dbg !60
@test_global_var2 = dso_local global i32 0, align 4, !dbg !54
@count = dso_local global i32 0, align 4, !dbg !43
@cnt1 = dso_local global i32 0, align 4, !dbg !33
@test_global_condition3 = dso_local global i32 0, align 4, !dbg !62
@test_global_var3 = dso_local global i32 0, align 4, !dbg !56
@test_global_condition4 = dso_local global i32 0, align 4, !dbg !64
@cnt2 = dso_local global i32 0, align 4, !dbg !35
@cnt3 = dso_local global i32 0, align 4, !dbg !37
@cnt4 = dso_local global i32 0, align 4, !dbg !39
@cnt5 = dso_local global i32 0, align 4, !dbg !41
@jiffies = dso_local global i64 0, align 8, !dbg !15
@dev_count = dso_local global i32 0, align 4, !dbg !18
@io = dso_local global i32 0, align 4, !dbg !27
@irq = dso_local global i32 0, align 4, !dbg !29
@buf = dso_local global i32 0, align 4, !dbg !45
@test_global_array = dso_local global [10000 x i32] zeroinitializer, align 16, !dbg !47
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [4 x void ()*] [void ()* @closer1, void ()* @closer2, void ()* @writer1, void ()* @writer2]
@__thread_functions__ = constant void ()** getelementptr inbounds ([4 x void ()*], [4 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 4
@__thread_priorities_internal_array = private constant [4 x i32] [i32 2, i32 2, i32 4, i32 4]
@__thread_priorities__ = constant i32* getelementptr inbounds ([4 x i32], [4 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_lock(i32 %l) #0 !dbg !70 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !73, metadata !DIExpression()), !dbg !74
  br label %do.body, !dbg !75

do.body:                                          ; preds = %entry
  br label %while.cond, !dbg !76

while.cond:                                       ; preds = %while.body, %do.body
  %0 = load i32, i32* %l.addr, align 4, !dbg !78
  %tobool = icmp ne i32 %0, 0, !dbg !76
  br i1 %tobool, label %while.body, label %while.end, !dbg !76

while.body:                                       ; preds = %while.cond
  br label %while.cond, !dbg !76, !llvm.loop !79

while.end:                                        ; preds = %while.cond
  br label %do.end, !dbg !82

do.end:                                           ; preds = %while.end
  ret void, !dbg !83
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_unlock(i32 %l) #0 !dbg !84 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !85, metadata !DIExpression()), !dbg !86
  br label %do.body, !dbg !87

do.body:                                          ; preds = %entry
  store i32 0, i32* %l.addr, align 4, !dbg !88
  br label %do.end, !dbg !90

do.end:                                           ; preds = %do.body
  ret void, !dbg !91
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @outb(i32 %v, i32 %l) #0 !dbg !92 {
entry:
  %v.addr = alloca i32, align 4
  %l.addr = alloca i32, align 4
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !95, metadata !DIExpression()), !dbg !96
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !97, metadata !DIExpression()), !dbg !98
  br label %do.body, !dbg !99

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %v.addr, align 4, !dbg !100
  store i32 %0, i32* %l.addr, align 4, !dbg !102
  br label %do.end, !dbg !103

do.end:                                           ; preds = %do.body
  ret void, !dbg !104
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @udelay(i32 %t) #0 !dbg !105 {
entry:
  %t.addr = alloca i32, align 4
  store i32 %t, i32* %t.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %t.addr, metadata !106, metadata !DIExpression()), !dbg !107
  br label %do.body, !dbg !108

do.body:                                          ; preds = %entry
  br label %do.end, !dbg !109

do.end:                                           ; preds = %do.body
  ret void, !dbg !111
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @clear_bit(i32 %unused, i32 %v) #0 !dbg !112 {
entry:
  %unused.addr = alloca i32, align 4
  %v.addr = alloca i32, align 4
  store i32 %unused, i32* %unused.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %unused.addr, metadata !113, metadata !DIExpression()), !dbg !114
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !115, metadata !DIExpression()), !dbg !116
  br label %do.body, !dbg !117

do.body:                                          ; preds = %entry
  store i32 0, i32* %v.addr, align 4, !dbg !118
  br label %do.end, !dbg !120

do.end:                                           ; preds = %do.body
  ret void, !dbg !121
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @up(i32 %a) #0 !dbg !122 {
entry:
  %a.addr = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !123, metadata !DIExpression()), !dbg !124
  br label %do.body, !dbg !125

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %a.addr, align 4, !dbg !126
  %add = add nsw i32 %0, 1, !dbg !126
  store i32 %add, i32* %a.addr, align 4, !dbg !126
  br label %do.end, !dbg !128

do.end:                                           ; preds = %do.body
  ret void, !dbg !129
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdt_ctr_mode(i32 %ctr, i32 %mode) #0 !dbg !130 {
entry:
  %ctr.addr = alloca i32, align 4
  %mode.addr = alloca i32, align 4
  store i32 %ctr, i32* %ctr.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %ctr.addr, metadata !131, metadata !DIExpression()), !dbg !132
  store i32 %mode, i32* %mode.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %mode.addr, metadata !133, metadata !DIExpression()), !dbg !134
  br label %do.body, !dbg !135

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %ctr.addr, align 4, !dbg !136
  %mul = mul nsw i32 %0, 2, !dbg !138
  %mul1 = mul nsw i32 %mul, 2, !dbg !139
  %mul2 = mul nsw i32 %mul1, 2, !dbg !140
  %mul3 = mul nsw i32 %mul2, 2, !dbg !141
  %mul4 = mul nsw i32 %mul3, 2, !dbg !142
  %mul5 = mul nsw i32 %mul4, 2, !dbg !143
  %1 = load i32, i32* %ctr.addr, align 4, !dbg !144
  call void @outb(i32 %1, i32 0), !dbg !144
  br label %do.end, !dbg !145

do.end:                                           ; preds = %do.body
  ret void, !dbg !146
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdt_ctr_load(i32 %ctr, i32 %val) #0 !dbg !147 {
entry:
  %ctr.addr = alloca i32, align 4
  %val.addr = alloca i32, align 4
  store i32 %ctr, i32* %ctr.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %ctr.addr, metadata !148, metadata !DIExpression()), !dbg !149
  store i32 %val, i32* %val.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %val.addr, metadata !150, metadata !DIExpression()), !dbg !151
  br label %do.body, !dbg !152

do.body:                                          ; preds = %entry
  br label %do.end, !dbg !153

do.end:                                           ; preds = %do.body
  ret void, !dbg !155
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_stop() #0 !dbg !156 {
entry:
  br label %do.body, !dbg !159

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @wdtpci_lock, align 4, !dbg !160
  call void @spin_lock(i32 %0), !dbg !162
  %1 = load i8, i8* @wdt_dc_port, align 1, !dbg !163
  call void @wdt_ctr_load(i32 2, i32 0), !dbg !164
  %2 = load i32, i32* @wdtpci_lock, align 4, !dbg !165
  call void @spin_unlock(i32 %2), !dbg !166
  br label %do.end, !dbg !167

do.end:                                           ; preds = %do.body
  ret void, !dbg !168
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_ping() #0 !dbg !169 {
entry:
  br label %do.body, !dbg !170

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @wdtpci_lock, align 4, !dbg !171
  call void @spin_lock(i32 %0), !dbg !173
  %1 = load i8, i8* @wdt_dc_port, align 1, !dbg !174
  call void @wdt_ctr_mode(i32 1, i32 2), !dbg !175
  %2 = load i32, i32* @wd_heartbeat, align 4, !dbg !176
  call void @wdt_ctr_load(i32 1, i32 %2), !dbg !177
  %3 = load i8, i8* @wdt_dc_port, align 1, !dbg !178
  %conv = sext i8 %3 to i32, !dbg !178
  call void @outb(i32 0, i32 %conv), !dbg !178
  %4 = load i32, i32* @wdtpci_lock, align 4, !dbg !179
  call void @spin_unlock(i32 %4), !dbg !180
  br label %do.end, !dbg !181

do.end:                                           ; preds = %do.body
  ret void, !dbg !182
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_write(i32 %count) #0 !dbg !183 {
entry:
  %count.addr = alloca i32, align 4
  store i32 %count, i32* %count.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addr, metadata !184, metadata !DIExpression()), !dbg !185
  br label %do.body, !dbg !186

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %count.addr, align 4, !dbg !187
  %tobool = icmp ne i32 %0, 0, !dbg !187
  br i1 %tobool, label %if.then, label %if.end6, !dbg !190

if.then:                                          ; preds = %do.body
  %1 = load i32, i32* @nowayout, align 4, !dbg !191
  %tobool1 = icmp ne i32 %1, 0, !dbg !191
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !194

if.then2:                                         ; preds = %if.then
  store i32 0, i32* @expect_close, align 4, !dbg !195
  %2 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !197
  %conv = sext i8 %2 to i32, !dbg !197
  %cmp = icmp eq i32 %conv, 86, !dbg !199
  br i1 %cmp, label %if.then4, label %if.end, !dbg !200

if.then4:                                         ; preds = %if.then2
  store i32 42, i32* @expect_close, align 4, !dbg !201
  br label %if.end, !dbg !203

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !204

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !205

if.end6:                                          ; preds = %if.end5, %do.body
  br label %do.end, !dbg !206

do.end:                                           ; preds = %if.end6
  ret void, !dbg !207
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_release() #0 !dbg !208 {
entry:
  br label %do.body, !dbg !209

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @expect_close, align 4, !dbg !210
  %cmp = icmp ne i32 %0, 42, !dbg !213
  br i1 %cmp, label %if.then, label %if.else, !dbg !214

if.then:                                          ; preds = %do.body
  br label %if.end, !dbg !215

if.else:                                          ; preds = %do.body
  call void @wdtpci_stop(), !dbg !217
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  store i32 0, i32* @expect_close, align 4, !dbg !219
  %1 = load i32, i32* @open_sem, align 4, !dbg !220
  call void @up(i32 %1), !dbg !221
  br label %do.end, !dbg !222

do.end:                                           ; preds = %if.end
  ret void, !dbg !223
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @JudgeCondi() #0 !dbg !224 {
entry:
  %reader1 = alloca i32, align 4
  %reader2 = alloca i32, align 4
  %reader3 = alloca i32, align 4
  %reader4 = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %reader1, metadata !225, metadata !DIExpression()), !dbg !226
  call void @llvm.dbg.declare(metadata i32* %reader2, metadata !227, metadata !DIExpression()), !dbg !228
  call void @llvm.dbg.declare(metadata i32* %reader3, metadata !229, metadata !DIExpression()), !dbg !230
  call void @llvm.dbg.declare(metadata i32* %reader4, metadata !231, metadata !DIExpression()), !dbg !232
  %0 = load i32, i32* @test_global_condition1, align 4, !dbg !233
  %cmp = icmp eq i32 %0, 1, !dbg !235
  br i1 %cmp, label %if.then, label %if.end, !dbg !236

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @test_global_var1, align 4, !dbg !237
  store i32 %1, i32* %reader1, align 4, !dbg !238
  br label %if.end, !dbg !239

if.end:                                           ; preds = %if.then, %entry
  %2 = load i32, i32* @test_global_condition2, align 4, !dbg !240
  %cmp1 = icmp eq i32 %2, 1, !dbg !242
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !243

if.then2:                                         ; preds = %if.end
  %3 = load i32, i32* @test_global_var1, align 4, !dbg !244
  store i32 %3, i32* %reader2, align 4, !dbg !245
  br label %if.end3, !dbg !246

if.end3:                                          ; preds = %if.then2, %if.end
  %4 = load i32, i32* @test_global_var2, align 4, !dbg !247
  store i32 %4, i32* %reader3, align 4, !dbg !248
  %5 = load i32, i32* @test_global_var2, align 4, !dbg !249
  store i32 %5, i32* %reader4, align 4, !dbg !250
  ret void, !dbg !251
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer1() #0 !dbg !252 {
entry:
  call void @_sym_notify_basic_block(i64 97544080)
  %reader1.i = alloca i32, align 4
  %reader2.i = alloca i32, align 4
  %reader3.i = alloca i32, align 4
  %reader4.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !253
  call void @__schedule__(i32 19, i32 1002, i32 0, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !253
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !253
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !254
  call void @__schedule__(i32 20, i32 1003, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !254
  store i32 42, i32* @expect_close, align 4, !dbg !254
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !255
  call void @__schedule__(i32 21, i32 1004, i32 0, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !255
  store i32 1, i32* @count, align 4, !dbg !255
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !256
  call void @__schedule__(i32 22, i32 1006, i32 0, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !256
  %1 = load i32, i32* @count, align 4, !dbg !256
  %2 = icmp eq i8* null, %0, !dbg !256
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !256

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !256
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !256
  br label %entry.split.split, !dbg !256

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !256
  %tobool = icmp ne i32 %1, 0, !dbg !256
  %6 = icmp eq i8* null, %5, !dbg !258
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !258

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 97547264, i32 0, i32 0, i32 1006), !dbg !258
  br label %entry.split.split.split.split, !dbg !258

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !258

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 97544864), !dbg !259
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !259
  call void @__schedule__(i32 23, i32 1007, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !259
  %8 = load i32, i32* @nowayout, align 4, !dbg !259
  %9 = icmp eq i8* null, %7, !dbg !259
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !259

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !259
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !259
  br label %if.then.split.split, !dbg !259

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !259
  %tobool1 = icmp ne i32 %8, 0, !dbg !259
  %13 = icmp eq i8* null, %12, !dbg !262
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !262

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 97547792, i32 1, i32 0, i32 1007), !dbg !262
  br label %if.then.split.split.split.split, !dbg !262

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !262

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 97544944), !dbg !263
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !263
  call void @__schedule__(i32 24, i32 1012, i32 0, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !263
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !263
  %16 = icmp eq i8* null, %14, !dbg !263
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !263

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !263
  br label %if.then2.split.split, !dbg !263

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !263
  %conv = sext i8 %15 to i32, !dbg !263
  %19 = icmp eq i8* null, %18, !dbg !266
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !266

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !266
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !266
  br label %if.then2.split.split.split.split, !dbg !266

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !266
  %cmp = icmp ne i32 %conv, 86, !dbg !266
  %23 = icmp eq i8* null, %22, !dbg !267
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !267

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 97548480, i32 2, i32 0, i32 1012), !dbg !267
  br label %if.then2.split.split.split.split.split.split, !dbg !267

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !267

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 97545024), !dbg !268
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !268
  call void @__schedule__(i32 25, i32 1013, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !268
  store i32 0, i32* @expect_close, align 4, !dbg !268
  br label %if.end, !dbg !270

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 97545104), !dbg !271
  br label %if.end5, !dbg !271

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 97545184), !dbg !272
  br label %if.end6, !dbg !272

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 97545264), !dbg !273
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !273
  call void @__schedule__(i32 26, i32 1019, i32 0, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !273
  %25 = load i32, i32* @expect_close, align 4, !dbg !273
  %26 = icmp eq i8* null, %24, !dbg !275
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !275

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !275
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !275
  br label %if.end6.split.split, !dbg !275

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !275
  %cmp7 = icmp ne i32 %25, 42, !dbg !275
  %30 = icmp eq i8* null, %29, !dbg !276
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !276

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 97549728, i32 3, i32 0, i32 1019), !dbg !276
  br label %if.end6.split.split.split.split, !dbg !276

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !276

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 97545344), !dbg !277
  br label %if.end10, !dbg !277

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 97545424)
  br label %if.end10

if.end10:                                         ; preds = %if.else, %if.then9
  call void @_sym_notify_basic_block(i64 97545504), !dbg !279
  %31 = bitcast i32* %reader1.i to i8*, !dbg !279
  %32 = bitcast i32* %reader2.i to i8*, !dbg !279
  %33 = bitcast i32* %reader3.i to i8*, !dbg !279
  %34 = bitcast i32* %reader4.i to i8*, !dbg !279
  %35 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i1 true), !dbg !281
  call void @__schedule__(i32 27, i32 990, i32 0, i32 0, i8* bitcast (i32* @test_global_condition1 to i8*), i32 4), !dbg !281
  %36 = load i32, i32* @test_global_condition1, align 4, !dbg !281
  %37 = icmp eq i8* null, %35, !dbg !282
  br i1 %37, label %if.end10.split.split, label %if.end10.split, !dbg !282

if.end10.split:                                   ; preds = %if.end10
  %38 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !282
  %39 = call i8* @_sym_build_equal(i8* %35, i8* %38), !dbg !282
  br label %if.end10.split.split, !dbg !282

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %40 = phi i8* [ null, %if.end10 ], [ %39, %if.end10.split ], !dbg !282
  %cmp.i = icmp eq i32 %36, 1, !dbg !282
  %41 = icmp eq i8* null, %40, !dbg !283
  br i1 %41, label %if.end10.split.split.split.split, label %if.end10.split.split.split, !dbg !283

if.end10.split.split.split:                       ; preds = %if.end10.split.split
  call void @_sym_push_path_constraint_schedule(i8* %40, i1 %cmp.i, i64 97747360, i32 4, i32 0, i32 990), !dbg !283
  br label %if.end10.split.split.split.split, !dbg !283

if.end10.split.split.split.split:                 ; preds = %if.end10.split.split.split, %if.end10.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !283

if.then.i:                                        ; preds = %if.end10.split.split.split.split
  call void @_sym_notify_basic_block(i64 97597712), !dbg !284
  %42 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !284
  call void @__schedule__(i32 28, i32 990, i32 0, i32 0, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !284
  %43 = load i32, i32* @test_global_var1, align 4, !dbg !284
  %44 = ptrtoint i32* %reader1.i to i64, !dbg !285
  call void @_sym_write_memory(i64 %44, i64 4, i8* %42, i1 true), !dbg !285
  %45 = bitcast i32* %reader1.i to i8*, !dbg !285
  call void @__schedule__(i32 29, i32 990, i32 0, i32 1, i8* %45, i32 4), !dbg !285
  store i32 %43, i32* %reader1.i, align 4, !dbg !285
  br label %if.end.i, !dbg !286

if.end.i:                                         ; preds = %if.then.i, %if.end10.split.split.split.split
  call void @_sym_notify_basic_block(i64 97760096), !dbg !287
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i1 true), !dbg !287
  call void @__schedule__(i32 30, i32 991, i32 0, i32 0, i8* bitcast (i32* @test_global_condition2 to i8*), i32 4), !dbg !287
  %47 = load i32, i32* @test_global_condition2, align 4, !dbg !287
  %48 = icmp eq i8* null, %46, !dbg !288
  br i1 %48, label %if.end.i.split.split, label %if.end.i.split, !dbg !288

if.end.i.split:                                   ; preds = %if.end.i
  %49 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !288
  %50 = call i8* @_sym_build_equal(i8* %46, i8* %49), !dbg !288
  br label %if.end.i.split.split, !dbg !288

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %51 = phi i8* [ null, %if.end.i ], [ %50, %if.end.i.split ], !dbg !288
  %cmp1.i = icmp eq i32 %47, 1, !dbg !288
  %52 = icmp eq i8* null, %51, !dbg !289
  br i1 %52, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !289

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %51, i1 %cmp1.i, i64 97749472, i32 5, i32 0, i32 991), !dbg !289
  br label %if.end.i.split.split.split.split, !dbg !289

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %JudgeCondi.exit, !dbg !289

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 97597264), !dbg !290
  %53 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !290
  call void @__schedule__(i32 31, i32 991, i32 0, i32 0, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !290
  %54 = load i32, i32* @test_global_var1, align 4, !dbg !290
  %55 = ptrtoint i32* %reader2.i to i64, !dbg !291
  call void @_sym_write_memory(i64 %55, i64 4, i8* %53, i1 true), !dbg !291
  %56 = bitcast i32* %reader2.i to i8*, !dbg !291
  call void @__schedule__(i32 32, i32 991, i32 0, i32 1, i8* %56, i32 4), !dbg !291
  store i32 %54, i32* %reader2.i, align 4, !dbg !291
  br label %JudgeCondi.exit, !dbg !292

JudgeCondi.exit:                                  ; preds = %if.then2.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 97756432), !dbg !293
  %57 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !293
  call void @__schedule__(i32 33, i32 993, i32 0, i32 0, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !293
  %58 = load i32, i32* @test_global_var2, align 4, !dbg !293
  %59 = ptrtoint i32* %reader3.i to i64, !dbg !294
  call void @_sym_write_memory(i64 %59, i64 4, i8* %57, i1 true), !dbg !294
  %60 = bitcast i32* %reader3.i to i8*, !dbg !294
  call void @__schedule__(i32 34, i32 993, i32 0, i32 1, i8* %60, i32 4), !dbg !294
  store i32 %58, i32* %reader3.i, align 4, !dbg !294
  %61 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !295
  call void @__schedule__(i32 35, i32 994, i32 0, i32 0, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !295
  %62 = load i32, i32* @test_global_var2, align 4, !dbg !295
  %63 = ptrtoint i32* %reader4.i to i64, !dbg !296
  call void @_sym_write_memory(i64 %63, i64 4, i8* %61, i1 true), !dbg !296
  %64 = bitcast i32* %reader4.i to i8*, !dbg !296
  call void @__schedule__(i32 36, i32 994, i32 0, i32 1, i8* %64, i32 4), !dbg !296
  store i32 %62, i32* %reader4.i, align 4, !dbg !296
  %65 = bitcast i32* %reader1.i to i8*, !dbg !297
  %66 = bitcast i32* %reader2.i to i8*, !dbg !297
  %67 = bitcast i32* %reader3.i to i8*, !dbg !297
  %68 = bitcast i32* %reader4.i to i8*, !dbg !297
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !298
  call void @__schedule__(i32 37, i32 1026, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !298
  store i32 0, i32* @expect_close, align 4, !dbg !298
  %69 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !299
  call void @__schedule__(i32 38, i32 1028, i32 0, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !299
  %70 = load i32, i32* @cnt1, align 4, !dbg !299
  %71 = icmp eq i8* null, %69, !dbg !299
  br i1 %71, label %JudgeCondi.exit.split.split, label %JudgeCondi.exit.split, !dbg !299

JudgeCondi.exit.split:                            ; preds = %JudgeCondi.exit
  %72 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !299
  %73 = call i8* @_sym_build_add(i8* %69, i8* %72), !dbg !299
  br label %JudgeCondi.exit.split.split, !dbg !299

JudgeCondi.exit.split.split:                      ; preds = %JudgeCondi.exit.split, %JudgeCondi.exit
  %74 = phi i8* [ null, %JudgeCondi.exit ], [ %73, %JudgeCondi.exit.split ], !dbg !299
  %inc = add nsw i32 %70, 1, !dbg !299
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %74, i1 true), !dbg !299
  call void @__schedule__(i32 39, i32 1028, i32 0, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !299
  store i32 %inc, i32* @cnt1, align 4, !dbg !299
  call void @__schedule__(i32 -1, i32 1030, i32 0, i32 3, i8* null, i32 -1), !dbg !300
  ret void, !dbg !300
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer2() #0 !dbg !301 {
entry:
  call void @_sym_notify_basic_block(i64 97550992)
  %reader5 = alloca i32, align 4
  %reader6 = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !302
  call void @__schedule__(i32 40, i32 1036, i32 1, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !302
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !302
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !303
  call void @__schedule__(i32 41, i32 1037, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !303
  store i32 42, i32* @expect_close, align 4, !dbg !303
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !304
  call void @__schedule__(i32 42, i32 1038, i32 1, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !304
  store i32 1, i32* @count, align 4, !dbg !304
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !305
  call void @__schedule__(i32 43, i32 1040, i32 1, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !305
  %1 = load i32, i32* @count, align 4, !dbg !305
  %2 = icmp eq i8* null, %0, !dbg !305
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !305

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !305
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !305
  br label %entry.split.split, !dbg !305

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !305
  %tobool = icmp ne i32 %1, 0, !dbg !305
  %6 = icmp eq i8* null, %5, !dbg !307
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !307

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 97556464, i32 6, i32 1, i32 1040), !dbg !307
  br label %entry.split.split.split.split, !dbg !307

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end14, !dbg !307

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 97552432), !dbg !308
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !308
  call void @__schedule__(i32 44, i32 1041, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !308
  %8 = load i32, i32* @nowayout, align 4, !dbg !308
  %9 = icmp eq i8* null, %7, !dbg !308
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !308

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !308
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !308
  br label %if.then.split.split, !dbg !308

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !308
  %tobool1 = icmp ne i32 %8, 0, !dbg !308
  %13 = icmp eq i8* null, %12, !dbg !311
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !311

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 97556992, i32 7, i32 1, i32 1041), !dbg !311
  br label %if.then.split.split.split.split, !dbg !311

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !311

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 97552512), !dbg !312
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !312
  call void @__schedule__(i32 45, i32 1046, i32 1, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !312
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !312
  %16 = icmp eq i8* null, %14, !dbg !312
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !312

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !312
  br label %if.then2.split.split, !dbg !312

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !312
  %conv = sext i8 %15 to i32, !dbg !312
  %19 = icmp eq i8* null, %18, !dbg !315
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !315

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !315
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !315
  br label %if.then2.split.split.split.split, !dbg !315

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !315
  %cmp = icmp ne i32 %conv, 86, !dbg !315
  %23 = icmp eq i8* null, %22, !dbg !316
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !316

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 97557680, i32 8, i32 1, i32 1046), !dbg !316
  br label %if.then2.split.split.split.split.split.split, !dbg !316

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !316

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 97552592), !dbg !317
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !317
  call void @__schedule__(i32 46, i32 1047, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !317
  store i32 0, i32* @expect_close, align 4, !dbg !317
  br label %if.end, !dbg !319

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 97552672), !dbg !320
  br label %if.end5, !dbg !320

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 97552752), !dbg !321
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i1 true), !dbg !321
  call void @__schedule__(i32 47, i32 1050, i32 1, i32 0, i8* bitcast (i32* @test_global_condition3 to i8*), i32 4), !dbg !321
  %25 = load i32, i32* @test_global_condition3, align 4, !dbg !321
  %26 = icmp eq i8* null, %24, !dbg !323
  br i1 %26, label %if.end5.split.split, label %if.end5.split, !dbg !323

if.end5.split:                                    ; preds = %if.end5
  %27 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !323
  %28 = call i8* @_sym_build_equal(i8* %24, i8* %27), !dbg !323
  br label %if.end5.split.split, !dbg !323

if.end5.split.split:                              ; preds = %if.end5.split, %if.end5
  %29 = phi i8* [ null, %if.end5 ], [ %28, %if.end5.split ], !dbg !323
  %cmp6 = icmp eq i32 %25, 1, !dbg !323
  %30 = icmp eq i8* null, %29, !dbg !324
  br i1 %30, label %if.end5.split.split.split.split, label %if.end5.split.split.split, !dbg !324

if.end5.split.split.split:                        ; preds = %if.end5.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp6, i64 97558768, i32 9, i32 1, i32 1050), !dbg !324
  br label %if.end5.split.split.split.split, !dbg !324

if.end5.split.split.split.split:                  ; preds = %if.end5.split.split.split, %if.end5.split.split
  br i1 %cmp6, label %if.then8, label %if.end9, !dbg !324

if.then8:                                         ; preds = %if.end5.split.split.split.split
  call void @_sym_notify_basic_block(i64 97552832), !dbg !325
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i1 true), !dbg !325
  call void @__schedule__(i32 48, i32 1050, i32 1, i32 0, i8* bitcast (i32* @test_global_var3 to i8*), i32 4), !dbg !325
  %32 = load i32, i32* @test_global_var3, align 4, !dbg !325
  %33 = ptrtoint i32* %reader5 to i64, !dbg !326
  call void @_sym_write_memory(i64 %33, i64 4, i8* %31, i1 true), !dbg !326
  %34 = bitcast i32* %reader5 to i8*, !dbg !326
  call void @__schedule__(i32 49, i32 1050, i32 1, i32 1, i8* %34, i32 4), !dbg !326
  store i32 %32, i32* %reader5, align 4, !dbg !326
  br label %if.end9, !dbg !327

if.end9:                                          ; preds = %if.then8, %if.end5.split.split.split.split
  call void @_sym_notify_basic_block(i64 97552912), !dbg !328
  %35 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i1 true), !dbg !328
  call void @__schedule__(i32 50, i32 1051, i32 1, i32 0, i8* bitcast (i32* @test_global_condition4 to i8*), i32 4), !dbg !328
  %36 = load i32, i32* @test_global_condition4, align 4, !dbg !328
  %37 = icmp eq i8* null, %35, !dbg !330
  br i1 %37, label %if.end9.split.split, label %if.end9.split, !dbg !330

if.end9.split:                                    ; preds = %if.end9
  %38 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !330
  %39 = call i8* @_sym_build_equal(i8* %35, i8* %38), !dbg !330
  br label %if.end9.split.split, !dbg !330

if.end9.split.split:                              ; preds = %if.end9.split, %if.end9
  %40 = phi i8* [ null, %if.end9 ], [ %39, %if.end9.split ], !dbg !330
  %cmp10 = icmp eq i32 %36, 1, !dbg !330
  %41 = icmp eq i8* null, %40, !dbg !331
  br i1 %41, label %if.end9.split.split.split.split, label %if.end9.split.split.split, !dbg !331

if.end9.split.split.split:                        ; preds = %if.end9.split.split
  call void @_sym_push_path_constraint_schedule(i8* %40, i1 %cmp10, i64 97559856, i32 10, i32 1, i32 1051), !dbg !331
  br label %if.end9.split.split.split.split, !dbg !331

if.end9.split.split.split.split:                  ; preds = %if.end9.split.split.split, %if.end9.split.split
  br i1 %cmp10, label %if.then12, label %if.end13, !dbg !331

if.then12:                                        ; preds = %if.end9.split.split.split.split
  call void @_sym_notify_basic_block(i64 97552992), !dbg !332
  %42 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i1 true), !dbg !332
  call void @__schedule__(i32 51, i32 1051, i32 1, i32 0, i8* bitcast (i32* @test_global_var3 to i8*), i32 4), !dbg !332
  %43 = load i32, i32* @test_global_var3, align 4, !dbg !332
  %44 = ptrtoint i32* %reader6 to i64, !dbg !333
  call void @_sym_write_memory(i64 %44, i64 4, i8* %42, i1 true), !dbg !333
  %45 = bitcast i32* %reader6 to i8*, !dbg !333
  call void @__schedule__(i32 52, i32 1051, i32 1, i32 1, i8* %45, i32 4), !dbg !333
  store i32 %43, i32* %reader6, align 4, !dbg !333
  br label %if.end13, !dbg !334

if.end13:                                         ; preds = %if.then12, %if.end9.split.split.split.split
  call void @_sym_notify_basic_block(i64 97553072), !dbg !335
  br label %if.end14, !dbg !335

if.end14:                                         ; preds = %if.end13, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 97553152), !dbg !336
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !336
  call void @__schedule__(i32 53, i32 1055, i32 1, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !336
  %47 = load i32, i32* @expect_close, align 4, !dbg !336
  %48 = icmp eq i8* null, %46, !dbg !338
  br i1 %48, label %if.end14.split.split, label %if.end14.split, !dbg !338

if.end14.split:                                   ; preds = %if.end14
  %49 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !338
  %50 = call i8* @_sym_build_not_equal(i8* %46, i8* %49), !dbg !338
  br label %if.end14.split.split, !dbg !338

if.end14.split.split:                             ; preds = %if.end14.split, %if.end14
  %51 = phi i8* [ null, %if.end14 ], [ %50, %if.end14.split ], !dbg !338
  %cmp15 = icmp ne i32 %47, 42, !dbg !338
  %52 = icmp eq i8* null, %51, !dbg !339
  br i1 %52, label %if.end14.split.split.split.split, label %if.end14.split.split.split, !dbg !339

if.end14.split.split.split:                       ; preds = %if.end14.split.split
  call void @_sym_push_path_constraint_schedule(i8* %51, i1 %cmp15, i64 97561104, i32 11, i32 1, i32 1055), !dbg !339
  br label %if.end14.split.split.split.split, !dbg !339

if.end14.split.split.split.split:                 ; preds = %if.end14.split.split.split, %if.end14.split.split
  br i1 %cmp15, label %if.then17, label %if.else, !dbg !339

if.then17:                                        ; preds = %if.end14.split.split.split.split
  call void @_sym_notify_basic_block(i64 97553232), !dbg !340
  br label %if.end18, !dbg !340

if.else:                                          ; preds = %if.end14.split.split.split.split
  call void @_sym_notify_basic_block(i64 97553312)
  br label %if.end18

if.end18:                                         ; preds = %if.else, %if.then17
  call void @_sym_notify_basic_block(i64 97553392), !dbg !342
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !342
  call void @__schedule__(i32 54, i32 1061, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !342
  store i32 0, i32* @expect_close, align 4, !dbg !342
  %53 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !343
  call void @__schedule__(i32 55, i32 1063, i32 1, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !343
  %54 = load i32, i32* @cnt2, align 4, !dbg !343
  %55 = icmp eq i8* null, %53, !dbg !343
  br i1 %55, label %if.end18.split.split, label %if.end18.split, !dbg !343

if.end18.split:                                   ; preds = %if.end18
  %56 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !343
  %57 = call i8* @_sym_build_add(i8* %53, i8* %56), !dbg !343
  br label %if.end18.split.split, !dbg !343

if.end18.split.split:                             ; preds = %if.end18.split, %if.end18
  %58 = phi i8* [ null, %if.end18 ], [ %57, %if.end18.split ], !dbg !343
  %inc = add nsw i32 %54, 1, !dbg !343
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %58, i1 true), !dbg !343
  call void @__schedule__(i32 56, i32 1063, i32 1, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !343
  store i32 %inc, i32* @cnt2, align 4, !dbg !343
  call void @__schedule__(i32 -1, i32 1066, i32 1, i32 3, i8* null, i32 -1), !dbg !344
  ret void, !dbg !344
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer1() #0 !dbg !345 {
entry:
  call void @_sym_notify_basic_block(i64 97562192), !dbg !346
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !346
  call void @__schedule__(i32 57, i32 1071, i32 2, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !346
  store i32 0, i32* @count, align 4, !dbg !346
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !347
  call void @__schedule__(i32 58, i32 1072, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !347
  store i32 0, i32* @expect_close, align 4, !dbg !347
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !348
  call void @__schedule__(i32 59, i32 1074, i32 2, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !348
  %1 = load i32, i32* @count, align 4, !dbg !348
  %2 = icmp eq i8* null, %0, !dbg !348
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !348

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !348
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !348
  br label %entry.split.split, !dbg !348

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !348
  %tobool = icmp ne i32 %1, 0, !dbg !348
  %6 = icmp eq i8* null, %5, !dbg !350
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !350

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 97503504, i32 12, i32 2, i32 1074), !dbg !350
  br label %entry.split.split.split.split, !dbg !350

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !350

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 97501744), !dbg !351
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !351
  call void @__schedule__(i32 60, i32 1075, i32 2, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !351
  %8 = load i32, i32* @nowayout, align 4, !dbg !351
  %9 = icmp eq i8* null, %7, !dbg !351
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !351

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !351
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !351
  br label %if.then.split.split, !dbg !351

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !351
  %tobool1 = icmp ne i32 %8, 0, !dbg !351
  %13 = icmp eq i8* null, %12, !dbg !354
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !354

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 97504032, i32 13, i32 2, i32 1075), !dbg !354
  br label %if.then.split.split.split.split, !dbg !354

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !354

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 97501824), !dbg !355
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !355
  call void @__schedule__(i32 61, i32 1080, i32 2, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !355
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !355
  %16 = icmp eq i8* null, %14, !dbg !355
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !355

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !355
  br label %if.then2.split.split, !dbg !355

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !355
  %conv = sext i8 %15 to i32, !dbg !355
  %19 = icmp eq i8* null, %18, !dbg !358
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !358

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !358
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !358
  br label %if.then2.split.split.split.split, !dbg !358

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !358
  %cmp = icmp ne i32 %conv, 86, !dbg !358
  %23 = icmp eq i8* null, %22, !dbg !359
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !359

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 97570992, i32 14, i32 2, i32 1080), !dbg !359
  br label %if.then2.split.split.split.split.split.split, !dbg !359

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !359

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 97501904), !dbg !360
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !360
  call void @__schedule__(i32 62, i32 1081, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !360
  store i32 0, i32* @expect_close, align 4, !dbg !360
  br label %if.end, !dbg !362

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 97501984), !dbg !363
  br label %if.end5, !dbg !363

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 97502064), !dbg !364
  br label %if.end6, !dbg !364

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 97502144), !dbg !365
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i8* null, i1 true), !dbg !365
  call void @__schedule__(i32 63, i32 1085, i32 2, i32 1, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !365
  store i32 153, i32* @test_global_var1, align 4, !dbg !365
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !366
  call void @__schedule__(i32 64, i32 1086, i32 2, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !366
  %25 = load i32, i32* @cnt3, align 4, !dbg !366
  %26 = icmp eq i8* null, %24, !dbg !366
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !366

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !366
  %28 = call i8* @_sym_build_add(i8* %24, i8* %27), !dbg !366
  br label %if.end6.split.split, !dbg !366

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !366
  %inc = add nsw i32 %25, 1, !dbg !366
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %29, i1 true), !dbg !366
  call void @__schedule__(i32 65, i32 1086, i32 2, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !366
  store i32 %inc, i32* @cnt3, align 4, !dbg !366
  call void @__schedule__(i32 -1, i32 1088, i32 2, i32 3, i8* null, i32 -1), !dbg !367
  ret void, !dbg !367
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer2() #0 !dbg !368 {
entry:
  call void @_sym_notify_basic_block(i64 97535952), !dbg !369
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !369
  call void @__schedule__(i32 66, i32 1093, i32 3, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !369
  store i32 0, i32* @count, align 4, !dbg !369
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !370
  call void @__schedule__(i32 67, i32 1094, i32 3, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !370
  store i32 0, i32* @expect_close, align 4, !dbg !370
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !371
  call void @__schedule__(i32 68, i32 1096, i32 3, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !371
  %1 = load i32, i32* @count, align 4, !dbg !371
  %2 = icmp eq i8* null, %0, !dbg !371
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !371

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !371
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !371
  br label %entry.split.split, !dbg !371

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !371
  %tobool = icmp ne i32 %1, 0, !dbg !371
  %6 = icmp eq i8* null, %5, !dbg !373
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !373

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 97577424, i32 15, i32 3, i32 1096), !dbg !373
  br label %entry.split.split.split.split, !dbg !373

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !373

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 97536032), !dbg !374
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !374
  call void @__schedule__(i32 69, i32 1097, i32 3, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !374
  %8 = load i32, i32* @nowayout, align 4, !dbg !374
  %9 = icmp eq i8* null, %7, !dbg !374
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !374

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !374
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !374
  br label %if.then.split.split, !dbg !374

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !374
  %tobool1 = icmp ne i32 %8, 0, !dbg !374
  %13 = icmp eq i8* null, %12, !dbg !377
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !377

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 97577952, i32 16, i32 3, i32 1097), !dbg !377
  br label %if.then.split.split.split.split, !dbg !377

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !377

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 97536112), !dbg !378
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !378
  call void @__schedule__(i32 70, i32 1102, i32 3, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !378
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !378
  %16 = icmp eq i8* null, %14, !dbg !378
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !378

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !378
  br label %if.then2.split.split, !dbg !378

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !378
  %conv = sext i8 %15 to i32, !dbg !378
  %19 = icmp eq i8* null, %18, !dbg !381
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !381

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !381
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !381
  br label %if.then2.split.split.split.split, !dbg !381

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !381
  %cmp = icmp ne i32 %conv, 86, !dbg !381
  %23 = icmp eq i8* null, %22, !dbg !382
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !382

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 97578640, i32 17, i32 3, i32 1102), !dbg !382
  br label %if.then2.split.split.split.split.split.split, !dbg !382

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !382

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 97536192), !dbg !383
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !383
  call void @__schedule__(i32 71, i32 1103, i32 3, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !383
  store i32 0, i32* @expect_close, align 4, !dbg !383
  br label %if.end, !dbg !385

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 97536272), !dbg !386
  br label %if.end5, !dbg !386

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 97536352), !dbg !387
  br label %if.end6, !dbg !387

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 97536432), !dbg !388
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !388
  call void @__schedule__(i32 72, i32 1107, i32 3, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !388
  %25 = load i32, i32* @cnt4, align 4, !dbg !388
  %26 = icmp eq i8* null, %24, !dbg !388
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !388

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !388
  %28 = call i8* @_sym_build_add(i8* %24, i8* %27), !dbg !388
  br label %if.end6.split.split, !dbg !388

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !388
  %inc = add nsw i32 %25, 1, !dbg !388
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %29, i1 true), !dbg !388
  call void @__schedule__(i32 73, i32 1107, i32 3, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !388
  store i32 %inc, i32* @cnt4, align 4, !dbg !388
  %30 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i1 true), !dbg !389
  call void @__schedule__(i32 74, i32 1108, i32 3, i32 0, i8* bitcast (i32* @test_global_condition3 to i8*), i32 4), !dbg !389
  %31 = load i32, i32* @test_global_condition3, align 4, !dbg !389
  %32 = icmp eq i8* null, %30, !dbg !391
  br i1 %32, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !391

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  %33 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !391
  %34 = call i8* @_sym_build_equal(i8* %30, i8* %33), !dbg !391
  br label %if.end6.split.split.split.split, !dbg !391

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  %35 = phi i8* [ null, %if.end6.split.split ], [ %34, %if.end6.split.split.split ], !dbg !391
  %cmp7 = icmp eq i32 %31, 0, !dbg !391
  %36 = icmp eq i8* null, %35, !dbg !392
  br i1 %36, label %if.end6.split.split.split.split.split.split, label %if.end6.split.split.split.split.split, !dbg !392

if.end6.split.split.split.split.split:            ; preds = %if.end6.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %35, i1 %cmp7, i64 97580336, i32 18, i32 3, i32 1108), !dbg !392
  br label %if.end6.split.split.split.split.split.split, !dbg !392

if.end6.split.split.split.split.split.split:      ; preds = %if.end6.split.split.split.split.split, %if.end6.split.split.split.split
  br i1 %cmp7, label %if.then9, label %if.end10, !dbg !392

if.then9:                                         ; preds = %if.end6.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 97536512), !dbg !393
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i8* null, i1 true), !dbg !393
  call void @__schedule__(i32 75, i32 1108, i32 3, i32 1, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !393
  store i32 85, i32* @test_global_var2, align 4, !dbg !393
  br label %if.end10, !dbg !394

if.end10:                                         ; preds = %if.then9, %if.end6.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 97536592), !dbg !395
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i8* null, i1 true), !dbg !395
  call void @__schedule__(i32 76, i32 1109, i32 3, i32 1, i8* bitcast (i32* @test_global_var3 to i8*), i32 4), !dbg !395
  store i32 85, i32* @test_global_var3, align 4, !dbg !395
  call void @__schedule__(i32 -1, i32 1111, i32 3, i32 3, i8* null, i32 -1), !dbg !396
  ret void, !dbg !396
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer3(i8* %unused) #0 !dbg !397 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !401, metadata !DIExpression()), !dbg !402
  br label %while.cond, !dbg !403

while.cond:                                       ; preds = %while.body, %entry
  %0 = load i32, i32* @cnt4, align 4, !dbg !404
  %cmp = icmp slt i32 %0, 20, !dbg !405
  br i1 %cmp, label %while.body, label %while.end, !dbg !403

while.body:                                       ; preds = %while.cond
  %1 = load i32, i32* @cnt4, align 4, !dbg !406
  %inc = add nsw i32 %1, 1, !dbg !406
  store i32 %inc, i32* @cnt4, align 4, !dbg !406
  call void @wdtpci_write(i32 0), !dbg !408
  br label %while.cond, !dbg !403, !llvm.loop !409

while.end:                                        ; preds = %while.cond
  ret i8* null, !dbg !411
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer4(i8* %unused) #0 !dbg !412 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !413, metadata !DIExpression()), !dbg !414
  br label %while.cond, !dbg !415

while.cond:                                       ; preds = %while.body, %entry
  %0 = load i32, i32* @cnt5, align 4, !dbg !416
  %cmp = icmp slt i32 %0, 20, !dbg !417
  br i1 %cmp, label %while.body, label %while.end, !dbg !415

while.body:                                       ; preds = %while.cond
  call void @wdtpci_write(i32 0), !dbg !418
  %1 = load i32, i32* @cnt5, align 4, !dbg !420
  %inc = add nsw i32 %1, 1, !dbg !420
  store i32 %inc, i32* @cnt5, align 4, !dbg !420
  br label %while.cond, !dbg !415, !llvm.loop !421

while.end:                                        ; preds = %while.cond
  ret i8* null, !dbg !423
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer5(i8* %unused) #0 !dbg !424 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !425, metadata !DIExpression()), !dbg !426
  call void @wdtpci_write(i32 0), !dbg !427
  ret i8* null, !dbg !428
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer6(i8* %unused) #0 !dbg !429 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !430, metadata !DIExpression()), !dbg !431
  call void @wdtpci_write(i32 0), !dbg !432
  ret i8* null, !dbg !433
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer7(i8* %unused) #0 !dbg !434 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !435, metadata !DIExpression()), !dbg !436
  call void @wdtpci_write(i32 0), !dbg !437
  ret i8* null, !dbg !438
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer8(i8* %unused) #0 !dbg !439 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !440, metadata !DIExpression()), !dbg !441
  call void @wdtpci_write(i32 0), !dbg !442
  ret i8* null, !dbg !443
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer9(i8* %unused) #0 !dbg !444 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !445, metadata !DIExpression()), !dbg !446
  call void @wdtpci_write(i32 0), !dbg !447
  ret i8* null, !dbg !448
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer10(i8* %unused) #0 !dbg !449 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !450, metadata !DIExpression()), !dbg !451
  call void @wdtpci_write(i32 0), !dbg !452
  ret i8* null, !dbg !453
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer11(i8* %unused) #0 !dbg !454 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !455, metadata !DIExpression()), !dbg !456
  call void @wdtpci_write(i32 0), !dbg !457
  ret i8* null, !dbg !458
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer12(i8* %unused) #0 !dbg !459 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !460, metadata !DIExpression()), !dbg !461
  call void @wdtpci_write(i32 0), !dbg !462
  ret i8* null, !dbg !463
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer13(i8* %unused) #0 !dbg !464 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !465, metadata !DIExpression()), !dbg !466
  call void @wdtpci_write(i32 0), !dbg !467
  ret i8* null, !dbg !468
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer14(i8* %unused) #0 !dbg !469 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !470, metadata !DIExpression()), !dbg !471
  call void @wdtpci_write(i32 0), !dbg !472
  ret i8* null, !dbg !473
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer15(i8* %unused) #0 !dbg !474 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !475, metadata !DIExpression()), !dbg !476
  call void @wdtpci_write(i32 0), !dbg !477
  ret i8* null, !dbg !478
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer16(i8* %unused) #0 !dbg !479 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !480, metadata !DIExpression()), !dbg !481
  call void @wdtpci_write(i32 0), !dbg !482
  ret i8* null, !dbg !483
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer17(i8* %unused) #0 !dbg !484 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !485, metadata !DIExpression()), !dbg !486
  call void @wdtpci_write(i32 0), !dbg !487
  ret i8* null, !dbg !488
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer18(i8* %unused) #0 !dbg !489 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !490, metadata !DIExpression()), !dbg !491
  call void @wdtpci_write(i32 0), !dbg !492
  ret i8* null, !dbg !493
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer19(i8* %unused) #0 !dbg !494 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !495, metadata !DIExpression()), !dbg !496
  call void @wdtpci_write(i32 0), !dbg !497
  ret i8* null, !dbg !498
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer20(i8* %unused) #0 !dbg !499 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !500, metadata !DIExpression()), !dbg !501
  call void @wdtpci_write(i32 0), !dbg !502
  ret i8* null, !dbg !503
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer21(i8* %unused) #0 !dbg !504 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !505, metadata !DIExpression()), !dbg !506
  call void @wdtpci_write(i32 0), !dbg !507
  ret i8* null, !dbg !508
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer22(i8* %unused) #0 !dbg !509 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !510, metadata !DIExpression()), !dbg !511
  call void @wdtpci_write(i32 0), !dbg !512
  ret i8* null, !dbg !513
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer23(i8* %unused) #0 !dbg !514 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !515, metadata !DIExpression()), !dbg !516
  call void @wdtpci_write(i32 0), !dbg !517
  ret i8* null, !dbg !518
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer24(i8* %unused) #0 !dbg !519 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !520, metadata !DIExpression()), !dbg !521
  call void @wdtpci_write(i32 0), !dbg !522
  ret i8* null, !dbg !523
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer25(i8* %unused) #0 !dbg !524 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !525, metadata !DIExpression()), !dbg !526
  call void @wdtpci_write(i32 0), !dbg !527
  ret i8* null, !dbg !528
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer26(i8* %unused) #0 !dbg !529 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !530, metadata !DIExpression()), !dbg !531
  call void @wdtpci_write(i32 0), !dbg !532
  ret i8* null, !dbg !533
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer27(i8* %unused) #0 !dbg !534 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !535, metadata !DIExpression()), !dbg !536
  call void @wdtpci_write(i32 0), !dbg !537
  ret i8* null, !dbg !538
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer28(i8* %unused) #0 !dbg !539 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !540, metadata !DIExpression()), !dbg !541
  call void @wdtpci_write(i32 0), !dbg !542
  ret i8* null, !dbg !543
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer29(i8* %unused) #0 !dbg !544 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !545, metadata !DIExpression()), !dbg !546
  call void @wdtpci_write(i32 0), !dbg !547
  ret i8* null, !dbg !548
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !549 {
entry:
  call void @_sym_notify_basic_block(i64 97642416), !dbg !550
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !550
  store i32 0, i32* @count, align 4, !dbg !550
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !551
  store i32 0, i32* @expect_close, align 4, !dbg !551
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i8* null, i1 true), !dbg !552
  store i32 1, i32* @test_global_condition1, align 4, !dbg !552
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i8* null, i1 true), !dbg !553
  store i32 1, i32* @test_global_condition2, align 4, !dbg !553
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i8* null, i1 true), !dbg !554
  store i32 1, i32* @test_global_condition3, align 4, !dbg !554
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i8* null, i1 true), !dbg !555
  store i32 1, i32* @test_global_condition4, align 4, !dbg !555
  ret void, !dbg !556
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !557 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 0, i32* @count, align 4, !dbg !560
  store i32 0, i32* @expect_close, align 4, !dbg !561
  store i32 1, i32* @test_global_condition1, align 4, !dbg !562
  store i32 1, i32* @test_global_condition2, align 4, !dbg !563
  store i32 1, i32* @test_global_condition3, align 4, !dbg !564
  store i32 1, i32* @test_global_condition4, align 4, !dbg !565
  ret i32 0, !dbg !566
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
  store i32 60, i32* @heartbeat, align 4
  store i32 0, i32* @nowayout, align 4
  store i32 0, i32* @wdtpci_lock, align 4
  store i8 0, i8* @wdt_dc_port, align 1
  store i32 0, i32* @wd_heartbeat, align 4
  store i32 0, i32* @expect_close, align 4
  store i8 0, i8* @wdtpci_write_buf, align 1
  store i32 0, i32* @open_sem, align 4
  store i32 0, i32* @test_global_condition1, align 4
  store i32 0, i32* @test_global_var1, align 4
  store i32 0, i32* @test_global_condition2, align 4
  store i32 0, i32* @test_global_var2, align 4
  store i32 0, i32* @count, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @test_global_condition3, align 4
  store i32 0, i32* @test_global_var3, align 4
  store i32 0, i32* @test_global_condition4, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @cnt5, align 4
  store i64 0, i64* @jiffies, align 8
  store i32 0, i32* @dev_count, align 4
  store i32 0, i32* @io, align 4
  store i32 0, i32* @irq, align 4
  store i32 0, i32* @buf, align 4
  store [10000 x i32] zeroinitializer, [10000 x i32]* @test_global_array, align 4
  ret void
}

declare void @__dd4av_assert_fail__(i32, i32)

declare void @__schedule__(i32, i32, i32, i32, i8*, i32)

attributes #0 = { noinline nounwind optnone uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { argmemonly nofree nosync nounwind willreturn }
attributes #3 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!66, !67, !68}
!llvm.ident = !{!69}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "heartbeat", scope: !2, file: !3, line: 225, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !7, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "wdt_pci_1.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AV_NI/wdt_pci_1")
!4 = !{}
!5 = !{!6}
!6 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!7 = !{!0, !8, !11, !13, !15, !18, !20, !23, !25, !27, !29, !31, !33, !35, !37, !39, !41, !43, !45, !47, !52, !54, !56, !58, !60, !62, !64}
!8 = !DIGlobalVariableExpression(var: !9, expr: !DIExpression())
!9 = distinct !DIGlobalVariable(name: "nowayout", scope: !2, file: !3, line: 231, type: !10, isLocal: false, isDefinition: true)
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "wdtpci_write_buf", scope: !2, file: !3, line: 123, type: !6, isLocal: false, isDefinition: true)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(name: "wdt_dc_port", scope: !2, file: !3, line: 126, type: !6, isLocal: false, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "jiffies", scope: !2, file: !3, line: 129, type: !17, isLocal: false, isDefinition: true)
!17 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(name: "dev_count", scope: !2, file: !3, line: 211, type: !10, isLocal: false, isDefinition: true)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(name: "open_sem", scope: !2, file: !3, line: 214, type: !22, isLocal: false, isDefinition: true)
!22 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "wdtpci_lock", scope: !2, file: !3, line: 216, type: !10, isLocal: false, isDefinition: true)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "expect_close", scope: !2, file: !3, line: 217, type: !10, isLocal: false, isDefinition: true)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(name: "io", scope: !2, file: !3, line: 219, type: !10, isLocal: false, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(name: "irq", scope: !2, file: !3, line: 220, type: !10, isLocal: false, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "wd_heartbeat", scope: !2, file: !3, line: 226, type: !10, isLocal: false, isDefinition: true)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 970, type: !10, isLocal: false, isDefinition: true)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 970, type: !10, isLocal: false, isDefinition: true)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 970, type: !10, isLocal: false, isDefinition: true)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "cnt4", scope: !2, file: !3, line: 970, type: !10, isLocal: false, isDefinition: true)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(name: "cnt5", scope: !2, file: !3, line: 970, type: !10, isLocal: false, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(name: "count", scope: !2, file: !3, line: 971, type: !10, isLocal: false, isDefinition: true)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "buf", scope: !2, file: !3, line: 972, type: !10, isLocal: false, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "test_global_array", scope: !2, file: !3, line: 975, type: !49, isLocal: false, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 320000, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 10000)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "test_global_var1", scope: !2, file: !3, line: 976, type: !10, isLocal: false, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "test_global_var2", scope: !2, file: !3, line: 977, type: !10, isLocal: false, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(name: "test_global_var3", scope: !2, file: !3, line: 978, type: !10, isLocal: false, isDefinition: true)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(name: "test_global_condition1", scope: !2, file: !3, line: 979, type: !10, isLocal: false, isDefinition: true)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(name: "test_global_condition2", scope: !2, file: !3, line: 980, type: !10, isLocal: false, isDefinition: true)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "test_global_condition3", scope: !2, file: !3, line: 981, type: !10, isLocal: false, isDefinition: true)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(name: "test_global_condition4", scope: !2, file: !3, line: 982, type: !10, isLocal: false, isDefinition: true)
!66 = !{i32 7, !"Dwarf Version", i32 4}
!67 = !{i32 2, !"Debug Info Version", i32 3}
!68 = !{i32 1, !"wchar_size", i32 4}
!69 = !{!"clang version 12.0.1"}
!70 = distinct !DISubprogram(name: "spin_lock", scope: !3, file: !3, line: 145, type: !71, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!71 = !DISubroutineType(types: !72)
!72 = !{null, !10}
!73 = !DILocalVariable(name: "l", arg: 1, scope: !70, file: !3, line: 145, type: !10)
!74 = !DILocation(line: 145, column: 20, scope: !70)
!75 = !DILocation(line: 146, column: 3, scope: !70)
!76 = !DILocation(line: 147, column: 5, scope: !77)
!77 = distinct !DILexicalBlock(scope: !70, file: !3, line: 146, column: 6)
!78 = !DILocation(line: 147, column: 12, scope: !77)
!79 = distinct !{!79, !76, !80, !81}
!80 = !DILocation(line: 149, column: 5, scope: !77)
!81 = !{!"llvm.loop.mustprogress"}
!82 = !DILocation(line: 150, column: 3, scope: !77)
!83 = !DILocation(line: 151, column: 1, scope: !70)
!84 = distinct !DISubprogram(name: "spin_unlock", scope: !3, file: !3, line: 152, type: !71, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!85 = !DILocalVariable(name: "l", arg: 1, scope: !84, file: !3, line: 152, type: !10)
!86 = !DILocation(line: 152, column: 22, scope: !84)
!87 = !DILocation(line: 153, column: 3, scope: !84)
!88 = !DILocation(line: 154, column: 7, scope: !89)
!89 = distinct !DILexicalBlock(scope: !84, file: !3, line: 153, column: 6)
!90 = !DILocation(line: 155, column: 3, scope: !89)
!91 = !DILocation(line: 156, column: 1, scope: !84)
!92 = distinct !DISubprogram(name: "outb", scope: !3, file: !3, line: 158, type: !93, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!93 = !DISubroutineType(types: !94)
!94 = !{null, !10, !10}
!95 = !DILocalVariable(name: "v", arg: 1, scope: !92, file: !3, line: 158, type: !10)
!96 = !DILocation(line: 158, column: 15, scope: !92)
!97 = !DILocalVariable(name: "l", arg: 2, scope: !92, file: !3, line: 158, type: !10)
!98 = !DILocation(line: 158, column: 22, scope: !92)
!99 = !DILocation(line: 159, column: 3, scope: !92)
!100 = !DILocation(line: 160, column: 9, scope: !101)
!101 = distinct !DILexicalBlock(scope: !92, file: !3, line: 159, column: 6)
!102 = !DILocation(line: 160, column: 7, scope: !101)
!103 = !DILocation(line: 161, column: 3, scope: !101)
!104 = !DILocation(line: 162, column: 1, scope: !92)
!105 = distinct !DISubprogram(name: "udelay", scope: !3, file: !3, line: 168, type: !71, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!106 = !DILocalVariable(name: "t", arg: 1, scope: !105, file: !3, line: 168, type: !10)
!107 = !DILocation(line: 168, column: 17, scope: !105)
!108 = !DILocation(line: 169, column: 2, scope: !105)
!109 = !DILocation(line: 171, column: 3, scope: !110)
!110 = distinct !DILexicalBlock(scope: !105, file: !3, line: 169, column: 5)
!111 = !DILocation(line: 172, column: 1, scope: !105)
!112 = distinct !DISubprogram(name: "clear_bit", scope: !3, file: !3, line: 176, type: !93, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!113 = !DILocalVariable(name: "unused", arg: 1, scope: !112, file: !3, line: 176, type: !10)
!114 = !DILocation(line: 176, column: 20, scope: !112)
!115 = !DILocalVariable(name: "v", arg: 2, scope: !112, file: !3, line: 176, type: !10)
!116 = !DILocation(line: 176, column: 32, scope: !112)
!117 = !DILocation(line: 177, column: 3, scope: !112)
!118 = !DILocation(line: 178, column: 7, scope: !119)
!119 = distinct !DILexicalBlock(scope: !112, file: !3, line: 177, column: 6)
!120 = !DILocation(line: 179, column: 3, scope: !119)
!121 = !DILocation(line: 180, column: 1, scope: !112)
!122 = distinct !DISubprogram(name: "up", scope: !3, file: !3, line: 184, type: !71, scopeLine: 184, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!123 = !DILocalVariable(name: "a", arg: 1, scope: !122, file: !3, line: 184, type: !10)
!124 = !DILocation(line: 184, column: 13, scope: !122)
!125 = !DILocation(line: 185, column: 3, scope: !122)
!126 = !DILocation(line: 185, column: 10, scope: !127)
!127 = distinct !DILexicalBlock(scope: !122, file: !3, line: 185, column: 6)
!128 = !DILocation(line: 186, column: 4, scope: !127)
!129 = !DILocation(line: 187, column: 1, scope: !122)
!130 = distinct !DISubprogram(name: "wdt_ctr_mode", scope: !3, file: !3, line: 256, type: !93, scopeLine: 256, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!131 = !DILocalVariable(name: "ctr", arg: 1, scope: !130, file: !3, line: 256, type: !10)
!132 = !DILocation(line: 256, column: 23, scope: !130)
!133 = !DILocalVariable(name: "mode", arg: 2, scope: !130, file: !3, line: 256, type: !10)
!134 = !DILocation(line: 256, column: 32, scope: !130)
!135 = !DILocation(line: 257, column: 3, scope: !130)
!136 = !DILocation(line: 258, column: 5, scope: !137)
!137 = distinct !DILexicalBlock(scope: !130, file: !3, line: 257, column: 6)
!138 = !DILocation(line: 258, column: 9, scope: !137)
!139 = !DILocation(line: 258, column: 13, scope: !137)
!140 = !DILocation(line: 258, column: 17, scope: !137)
!141 = !DILocation(line: 258, column: 21, scope: !137)
!142 = !DILocation(line: 258, column: 25, scope: !137)
!143 = !DILocation(line: 258, column: 29, scope: !137)
!144 = !DILocation(line: 259, column: 5, scope: !137)
!145 = !DILocation(line: 260, column: 3, scope: !137)
!146 = !DILocation(line: 261, column: 1, scope: !130)
!147 = distinct !DISubprogram(name: "wdt_ctr_load", scope: !3, file: !3, line: 269, type: !93, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!148 = !DILocalVariable(name: "ctr", arg: 1, scope: !147, file: !3, line: 269, type: !10)
!149 = !DILocation(line: 269, column: 23, scope: !147)
!150 = !DILocalVariable(name: "val", arg: 2, scope: !147, file: !3, line: 269, type: !10)
!151 = !DILocation(line: 269, column: 32, scope: !147)
!152 = !DILocation(line: 270, column: 3, scope: !147)
!153 = !DILocation(line: 272, column: 3, scope: !154)
!154 = distinct !DILexicalBlock(scope: !147, file: !3, line: 270, column: 6)
!155 = !DILocation(line: 273, column: 1, scope: !147)
!156 = distinct !DISubprogram(name: "wdtpci_stop", scope: !3, file: !3, line: 331, type: !157, scopeLine: 331, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!157 = !DISubroutineType(types: !158)
!158 = !{null}
!159 = !DILocation(line: 332, column: 3, scope: !156)
!160 = !DILocation(line: 333, column: 14, scope: !161)
!161 = distinct !DILexicalBlock(scope: !156, file: !3, line: 332, column: 6)
!162 = !DILocation(line: 333, column: 4, scope: !161)
!163 = !DILocation(line: 335, column: 11, scope: !161)
!164 = !DILocation(line: 336, column: 5, scope: !161)
!165 = !DILocation(line: 337, column: 16, scope: !161)
!166 = !DILocation(line: 337, column: 4, scope: !161)
!167 = !DILocation(line: 338, column: 3, scope: !161)
!168 = !DILocation(line: 339, column: 1, scope: !156)
!169 = distinct !DISubprogram(name: "wdtpci_ping", scope: !3, file: !3, line: 361, type: !157, scopeLine: 361, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!170 = !DILocation(line: 362, column: 3, scope: !169)
!171 = !DILocation(line: 363, column: 14, scope: !172)
!172 = distinct !DILexicalBlock(scope: !169, file: !3, line: 362, column: 6)
!173 = !DILocation(line: 363, column: 4, scope: !172)
!174 = !DILocation(line: 364, column: 11, scope: !172)
!175 = !DILocation(line: 365, column: 5, scope: !172)
!176 = !DILocation(line: 366, column: 20, scope: !172)
!177 = !DILocation(line: 366, column: 5, scope: !172)
!178 = !DILocation(line: 367, column: 5, scope: !172)
!179 = !DILocation(line: 368, column: 16, scope: !172)
!180 = !DILocation(line: 368, column: 4, scope: !172)
!181 = !DILocation(line: 369, column: 3, scope: !172)
!182 = !DILocation(line: 370, column: 1, scope: !169)
!183 = distinct !DISubprogram(name: "wdtpci_write", scope: !3, file: !3, line: 529, type: !71, scopeLine: 529, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!184 = !DILocalVariable(name: "count", arg: 1, scope: !183, file: !3, line: 529, type: !10)
!185 = !DILocation(line: 529, column: 23, scope: !183)
!186 = !DILocation(line: 530, column: 3, scope: !183)
!187 = !DILocation(line: 531, column: 9, scope: !188)
!188 = distinct !DILexicalBlock(scope: !189, file: !3, line: 531, column: 9)
!189 = distinct !DILexicalBlock(scope: !183, file: !3, line: 530, column: 6)
!190 = !DILocation(line: 531, column: 9, scope: !189)
!191 = !DILocation(line: 532, column: 12, scope: !192)
!192 = distinct !DILexicalBlock(scope: !193, file: !3, line: 532, column: 11)
!193 = distinct !DILexicalBlock(scope: !188, file: !3, line: 531, column: 16)
!194 = !DILocation(line: 532, column: 11, scope: !193)
!195 = !DILocation(line: 535, column: 22, scope: !196)
!196 = distinct !DILexicalBlock(scope: !192, file: !3, line: 532, column: 22)
!197 = !DILocation(line: 537, column: 13, scope: !198)
!198 = distinct !DILexicalBlock(scope: !196, file: !3, line: 537, column: 13)
!199 = !DILocation(line: 537, column: 30, scope: !198)
!200 = !DILocation(line: 537, column: 13, scope: !196)
!201 = !DILocation(line: 538, column: 24, scope: !202)
!202 = distinct !DILexicalBlock(scope: !198, file: !3, line: 537, column: 38)
!203 = !DILocation(line: 539, column: 9, scope: !202)
!204 = !DILocation(line: 540, column: 7, scope: !196)
!205 = !DILocation(line: 541, column: 5, scope: !193)
!206 = !DILocation(line: 542, column: 3, scope: !189)
!207 = !DILocation(line: 543, column: 1, scope: !183)
!208 = distinct !DISubprogram(name: "wdtpci_release", scope: !3, file: !3, line: 664, type: !157, scopeLine: 664, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!209 = !DILocation(line: 665, column: 3, scope: !208)
!210 = !DILocation(line: 666, column: 9, scope: !211)
!211 = distinct !DILexicalBlock(scope: !212, file: !3, line: 666, column: 9)
!212 = distinct !DILexicalBlock(scope: !208, file: !3, line: 665, column: 6)
!213 = !DILocation(line: 666, column: 22, scope: !211)
!214 = !DILocation(line: 666, column: 9, scope: !212)
!215 = !DILocation(line: 668, column: 5, scope: !216)
!216 = distinct !DILexicalBlock(scope: !211, file: !3, line: 666, column: 29)
!217 = !DILocation(line: 670, column: 7, scope: !218)
!218 = distinct !DILexicalBlock(scope: !211, file: !3, line: 668, column: 12)
!219 = !DILocation(line: 672, column: 18, scope: !212)
!220 = !DILocation(line: 673, column: 8, scope: !212)
!221 = !DILocation(line: 673, column: 5, scope: !212)
!222 = !DILocation(line: 674, column: 3, scope: !212)
!223 = !DILocation(line: 675, column: 1, scope: !208)
!224 = distinct !DISubprogram(name: "JudgeCondi", scope: !3, file: !3, line: 986, type: !157, scopeLine: 986, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!225 = !DILocalVariable(name: "reader1", scope: !224, file: !3, line: 987, type: !10)
!226 = !DILocation(line: 987, column: 7, scope: !224)
!227 = !DILocalVariable(name: "reader2", scope: !224, file: !3, line: 987, type: !10)
!228 = !DILocation(line: 987, column: 16, scope: !224)
!229 = !DILocalVariable(name: "reader3", scope: !224, file: !3, line: 988, type: !10)
!230 = !DILocation(line: 988, column: 7, scope: !224)
!231 = !DILocalVariable(name: "reader4", scope: !224, file: !3, line: 988, type: !10)
!232 = !DILocation(line: 988, column: 16, scope: !224)
!233 = !DILocation(line: 990, column: 7, scope: !234)
!234 = distinct !DILexicalBlock(scope: !224, file: !3, line: 990, column: 7)
!235 = !DILocation(line: 990, column: 30, scope: !234)
!236 = !DILocation(line: 990, column: 7, scope: !224)
!237 = !DILocation(line: 990, column: 46, scope: !234)
!238 = !DILocation(line: 990, column: 44, scope: !234)
!239 = !DILocation(line: 990, column: 36, scope: !234)
!240 = !DILocation(line: 991, column: 7, scope: !241)
!241 = distinct !DILexicalBlock(scope: !224, file: !3, line: 991, column: 7)
!242 = !DILocation(line: 991, column: 30, scope: !241)
!243 = !DILocation(line: 991, column: 7, scope: !224)
!244 = !DILocation(line: 991, column: 46, scope: !241)
!245 = !DILocation(line: 991, column: 44, scope: !241)
!246 = !DILocation(line: 991, column: 36, scope: !241)
!247 = !DILocation(line: 993, column: 13, scope: !224)
!248 = !DILocation(line: 993, column: 11, scope: !224)
!249 = !DILocation(line: 994, column: 13, scope: !224)
!250 = !DILocation(line: 994, column: 11, scope: !224)
!251 = !DILocation(line: 995, column: 1, scope: !224)
!252 = distinct !DISubprogram(name: "closer1", scope: !3, file: !3, line: 998, type: !157, scopeLine: 999, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!253 = !DILocation(line: 1002, column: 26, scope: !252)
!254 = !DILocation(line: 1003, column: 22, scope: !252)
!255 = !DILocation(line: 1004, column: 15, scope: !252)
!256 = !DILocation(line: 1006, column: 13, scope: !257)
!257 = distinct !DILexicalBlock(scope: !252, file: !3, line: 1006, column: 13)
!258 = !DILocation(line: 1006, column: 13, scope: !252)
!259 = !DILocation(line: 1007, column: 18, scope: !260)
!260 = distinct !DILexicalBlock(scope: !261, file: !3, line: 1007, column: 17)
!261 = distinct !DILexicalBlock(scope: !257, file: !3, line: 1006, column: 20)
!262 = !DILocation(line: 1007, column: 17, scope: !261)
!263 = !DILocation(line: 1012, column: 21, scope: !264)
!264 = distinct !DILexicalBlock(scope: !265, file: !3, line: 1012, column: 21)
!265 = distinct !DILexicalBlock(scope: !260, file: !3, line: 1007, column: 28)
!266 = !DILocation(line: 1012, column: 38, scope: !264)
!267 = !DILocation(line: 1012, column: 21, scope: !265)
!268 = !DILocation(line: 1013, column: 34, scope: !269)
!269 = distinct !DILexicalBlock(scope: !264, file: !3, line: 1012, column: 46)
!270 = !DILocation(line: 1014, column: 17, scope: !269)
!271 = !DILocation(line: 1015, column: 13, scope: !265)
!272 = !DILocation(line: 1016, column: 9, scope: !261)
!273 = !DILocation(line: 1019, column: 13, scope: !274)
!274 = distinct !DILexicalBlock(scope: !252, file: !3, line: 1019, column: 13)
!275 = !DILocation(line: 1019, column: 26, scope: !274)
!276 = !DILocation(line: 1019, column: 13, scope: !252)
!277 = !DILocation(line: 1021, column: 9, scope: !278)
!278 = distinct !DILexicalBlock(scope: !274, file: !3, line: 1019, column: 33)
!279 = !DILocation(line: 987, column: 7, scope: !224, inlinedAt: !280)
!280 = distinct !DILocation(line: 1025, column: 4, scope: !252)
!281 = !DILocation(line: 990, column: 7, scope: !234, inlinedAt: !280)
!282 = !DILocation(line: 990, column: 30, scope: !234, inlinedAt: !280)
!283 = !DILocation(line: 990, column: 7, scope: !224, inlinedAt: !280)
!284 = !DILocation(line: 990, column: 46, scope: !234, inlinedAt: !280)
!285 = !DILocation(line: 990, column: 44, scope: !234, inlinedAt: !280)
!286 = !DILocation(line: 990, column: 36, scope: !234, inlinedAt: !280)
!287 = !DILocation(line: 991, column: 7, scope: !241, inlinedAt: !280)
!288 = !DILocation(line: 991, column: 30, scope: !241, inlinedAt: !280)
!289 = !DILocation(line: 991, column: 7, scope: !224, inlinedAt: !280)
!290 = !DILocation(line: 991, column: 46, scope: !241, inlinedAt: !280)
!291 = !DILocation(line: 991, column: 44, scope: !241, inlinedAt: !280)
!292 = !DILocation(line: 991, column: 36, scope: !241, inlinedAt: !280)
!293 = !DILocation(line: 993, column: 13, scope: !224, inlinedAt: !280)
!294 = !DILocation(line: 993, column: 11, scope: !224, inlinedAt: !280)
!295 = !DILocation(line: 994, column: 13, scope: !224, inlinedAt: !280)
!296 = !DILocation(line: 994, column: 11, scope: !224, inlinedAt: !280)
!297 = !DILocation(line: 995, column: 1, scope: !224, inlinedAt: !280)
!298 = !DILocation(line: 1026, column: 22, scope: !252)
!299 = !DILocation(line: 1028, column: 13, scope: !252)
!300 = !DILocation(line: 1030, column: 1, scope: !252)
!301 = distinct !DISubprogram(name: "closer2", scope: !3, file: !3, line: 1032, type: !157, scopeLine: 1032, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!302 = !DILocation(line: 1036, column: 26, scope: !301)
!303 = !DILocation(line: 1037, column: 22, scope: !301)
!304 = !DILocation(line: 1038, column: 15, scope: !301)
!305 = !DILocation(line: 1040, column: 13, scope: !306)
!306 = distinct !DILexicalBlock(scope: !301, file: !3, line: 1040, column: 13)
!307 = !DILocation(line: 1040, column: 13, scope: !301)
!308 = !DILocation(line: 1041, column: 18, scope: !309)
!309 = distinct !DILexicalBlock(scope: !310, file: !3, line: 1041, column: 17)
!310 = distinct !DILexicalBlock(scope: !306, file: !3, line: 1040, column: 20)
!311 = !DILocation(line: 1041, column: 17, scope: !310)
!312 = !DILocation(line: 1046, column: 21, scope: !313)
!313 = distinct !DILexicalBlock(scope: !314, file: !3, line: 1046, column: 21)
!314 = distinct !DILexicalBlock(scope: !309, file: !3, line: 1041, column: 28)
!315 = !DILocation(line: 1046, column: 38, scope: !313)
!316 = !DILocation(line: 1046, column: 21, scope: !314)
!317 = !DILocation(line: 1047, column: 34, scope: !318)
!318 = distinct !DILexicalBlock(scope: !313, file: !3, line: 1046, column: 46)
!319 = !DILocation(line: 1048, column: 17, scope: !318)
!320 = !DILocation(line: 1049, column: 13, scope: !314)
!321 = !DILocation(line: 1050, column: 10, scope: !322)
!322 = distinct !DILexicalBlock(scope: !310, file: !3, line: 1050, column: 10)
!323 = !DILocation(line: 1050, column: 33, scope: !322)
!324 = !DILocation(line: 1050, column: 10, scope: !310)
!325 = !DILocation(line: 1050, column: 49, scope: !322)
!326 = !DILocation(line: 1050, column: 47, scope: !322)
!327 = !DILocation(line: 1050, column: 39, scope: !322)
!328 = !DILocation(line: 1051, column: 10, scope: !329)
!329 = distinct !DILexicalBlock(scope: !310, file: !3, line: 1051, column: 10)
!330 = !DILocation(line: 1051, column: 33, scope: !329)
!331 = !DILocation(line: 1051, column: 10, scope: !310)
!332 = !DILocation(line: 1051, column: 49, scope: !329)
!333 = !DILocation(line: 1051, column: 47, scope: !329)
!334 = !DILocation(line: 1051, column: 39, scope: !329)
!335 = !DILocation(line: 1052, column: 9, scope: !310)
!336 = !DILocation(line: 1055, column: 13, scope: !337)
!337 = distinct !DILexicalBlock(scope: !301, file: !3, line: 1055, column: 13)
!338 = !DILocation(line: 1055, column: 26, scope: !337)
!339 = !DILocation(line: 1055, column: 13, scope: !301)
!340 = !DILocation(line: 1057, column: 9, scope: !341)
!341 = distinct !DILexicalBlock(scope: !337, file: !3, line: 1055, column: 33)
!342 = !DILocation(line: 1061, column: 22, scope: !301)
!343 = !DILocation(line: 1063, column: 13, scope: !301)
!344 = !DILocation(line: 1066, column: 1, scope: !301)
!345 = distinct !DISubprogram(name: "writer1", scope: !3, file: !3, line: 1068, type: !157, scopeLine: 1068, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!346 = !DILocation(line: 1071, column: 15, scope: !345)
!347 = !DILocation(line: 1072, column: 22, scope: !345)
!348 = !DILocation(line: 1074, column: 13, scope: !349)
!349 = distinct !DILexicalBlock(scope: !345, file: !3, line: 1074, column: 13)
!350 = !DILocation(line: 1074, column: 13, scope: !345)
!351 = !DILocation(line: 1075, column: 18, scope: !352)
!352 = distinct !DILexicalBlock(scope: !353, file: !3, line: 1075, column: 17)
!353 = distinct !DILexicalBlock(scope: !349, file: !3, line: 1074, column: 20)
!354 = !DILocation(line: 1075, column: 17, scope: !353)
!355 = !DILocation(line: 1080, column: 21, scope: !356)
!356 = distinct !DILexicalBlock(scope: !357, file: !3, line: 1080, column: 21)
!357 = distinct !DILexicalBlock(scope: !352, file: !3, line: 1075, column: 28)
!358 = !DILocation(line: 1080, column: 38, scope: !356)
!359 = !DILocation(line: 1080, column: 21, scope: !357)
!360 = !DILocation(line: 1081, column: 34, scope: !361)
!361 = distinct !DILexicalBlock(scope: !356, file: !3, line: 1080, column: 46)
!362 = !DILocation(line: 1082, column: 17, scope: !361)
!363 = !DILocation(line: 1083, column: 13, scope: !357)
!364 = !DILocation(line: 1084, column: 9, scope: !353)
!365 = !DILocation(line: 1085, column: 21, scope: !345)
!366 = !DILocation(line: 1086, column: 13, scope: !345)
!367 = !DILocation(line: 1088, column: 1, scope: !345)
!368 = distinct !DISubprogram(name: "writer2", scope: !3, file: !3, line: 1090, type: !157, scopeLine: 1090, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!369 = !DILocation(line: 1093, column: 15, scope: !368)
!370 = !DILocation(line: 1094, column: 22, scope: !368)
!371 = !DILocation(line: 1096, column: 13, scope: !372)
!372 = distinct !DILexicalBlock(scope: !368, file: !3, line: 1096, column: 13)
!373 = !DILocation(line: 1096, column: 13, scope: !368)
!374 = !DILocation(line: 1097, column: 18, scope: !375)
!375 = distinct !DILexicalBlock(scope: !376, file: !3, line: 1097, column: 17)
!376 = distinct !DILexicalBlock(scope: !372, file: !3, line: 1096, column: 20)
!377 = !DILocation(line: 1097, column: 17, scope: !376)
!378 = !DILocation(line: 1102, column: 21, scope: !379)
!379 = distinct !DILexicalBlock(scope: !380, file: !3, line: 1102, column: 21)
!380 = distinct !DILexicalBlock(scope: !375, file: !3, line: 1097, column: 28)
!381 = !DILocation(line: 1102, column: 38, scope: !379)
!382 = !DILocation(line: 1102, column: 21, scope: !380)
!383 = !DILocation(line: 1103, column: 34, scope: !384)
!384 = distinct !DILexicalBlock(scope: !379, file: !3, line: 1102, column: 46)
!385 = !DILocation(line: 1104, column: 17, scope: !384)
!386 = !DILocation(line: 1105, column: 13, scope: !380)
!387 = !DILocation(line: 1106, column: 9, scope: !376)
!388 = !DILocation(line: 1107, column: 13, scope: !368)
!389 = !DILocation(line: 1108, column: 7, scope: !390)
!390 = distinct !DILexicalBlock(scope: !368, file: !3, line: 1108, column: 7)
!391 = !DILocation(line: 1108, column: 30, scope: !390)
!392 = !DILocation(line: 1108, column: 7, scope: !368)
!393 = !DILocation(line: 1108, column: 53, scope: !390)
!394 = !DILocation(line: 1108, column: 36, scope: !390)
!395 = !DILocation(line: 1109, column: 21, scope: !368)
!396 = !DILocation(line: 1111, column: 1, scope: !368)
!397 = distinct !DISubprogram(name: "writer3", scope: !3, file: !3, line: 1113, type: !398, scopeLine: 1113, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!398 = !DISubroutineType(types: !399)
!399 = !{!400, !400}
!400 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!401 = !DILocalVariable(name: "unused", arg: 1, scope: !397, file: !3, line: 1113, type: !400)
!402 = !DILocation(line: 1113, column: 21, scope: !397)
!403 = !DILocation(line: 1114, column: 5, scope: !397)
!404 = !DILocation(line: 1114, column: 11, scope: !397)
!405 = !DILocation(line: 1114, column: 16, scope: !397)
!406 = !DILocation(line: 1115, column: 13, scope: !407)
!407 = distinct !DILexicalBlock(scope: !397, file: !3, line: 1114, column: 25)
!408 = !DILocation(line: 1116, column: 9, scope: !407)
!409 = distinct !{!409, !403, !410, !81}
!410 = !DILocation(line: 1117, column: 5, scope: !397)
!411 = !DILocation(line: 1118, column: 5, scope: !397)
!412 = distinct !DISubprogram(name: "writer4", scope: !3, file: !3, line: 1121, type: !398, scopeLine: 1121, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!413 = !DILocalVariable(name: "unused", arg: 1, scope: !412, file: !3, line: 1121, type: !400)
!414 = !DILocation(line: 1121, column: 21, scope: !412)
!415 = !DILocation(line: 1122, column: 5, scope: !412)
!416 = !DILocation(line: 1122, column: 12, scope: !412)
!417 = !DILocation(line: 1122, column: 17, scope: !412)
!418 = !DILocation(line: 1123, column: 9, scope: !419)
!419 = distinct !DILexicalBlock(scope: !412, file: !3, line: 1122, column: 26)
!420 = !DILocation(line: 1124, column: 13, scope: !419)
!421 = distinct !{!421, !415, !422, !81}
!422 = !DILocation(line: 1125, column: 5, scope: !412)
!423 = !DILocation(line: 1126, column: 5, scope: !412)
!424 = distinct !DISubprogram(name: "writer5", scope: !3, file: !3, line: 1129, type: !398, scopeLine: 1129, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!425 = !DILocalVariable(name: "unused", arg: 1, scope: !424, file: !3, line: 1129, type: !400)
!426 = !DILocation(line: 1129, column: 21, scope: !424)
!427 = !DILocation(line: 1130, column: 3, scope: !424)
!428 = !DILocation(line: 1131, column: 3, scope: !424)
!429 = distinct !DISubprogram(name: "writer6", scope: !3, file: !3, line: 1134, type: !398, scopeLine: 1134, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!430 = !DILocalVariable(name: "unused", arg: 1, scope: !429, file: !3, line: 1134, type: !400)
!431 = !DILocation(line: 1134, column: 21, scope: !429)
!432 = !DILocation(line: 1135, column: 3, scope: !429)
!433 = !DILocation(line: 1136, column: 3, scope: !429)
!434 = distinct !DISubprogram(name: "writer7", scope: !3, file: !3, line: 1139, type: !398, scopeLine: 1139, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!435 = !DILocalVariable(name: "unused", arg: 1, scope: !434, file: !3, line: 1139, type: !400)
!436 = !DILocation(line: 1139, column: 21, scope: !434)
!437 = !DILocation(line: 1140, column: 3, scope: !434)
!438 = !DILocation(line: 1141, column: 3, scope: !434)
!439 = distinct !DISubprogram(name: "writer8", scope: !3, file: !3, line: 1144, type: !398, scopeLine: 1144, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!440 = !DILocalVariable(name: "unused", arg: 1, scope: !439, file: !3, line: 1144, type: !400)
!441 = !DILocation(line: 1144, column: 21, scope: !439)
!442 = !DILocation(line: 1145, column: 3, scope: !439)
!443 = !DILocation(line: 1146, column: 3, scope: !439)
!444 = distinct !DISubprogram(name: "writer9", scope: !3, file: !3, line: 1149, type: !398, scopeLine: 1149, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!445 = !DILocalVariable(name: "unused", arg: 1, scope: !444, file: !3, line: 1149, type: !400)
!446 = !DILocation(line: 1149, column: 21, scope: !444)
!447 = !DILocation(line: 1150, column: 3, scope: !444)
!448 = !DILocation(line: 1151, column: 3, scope: !444)
!449 = distinct !DISubprogram(name: "writer10", scope: !3, file: !3, line: 1154, type: !398, scopeLine: 1154, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!450 = !DILocalVariable(name: "unused", arg: 1, scope: !449, file: !3, line: 1154, type: !400)
!451 = !DILocation(line: 1154, column: 22, scope: !449)
!452 = !DILocation(line: 1155, column: 3, scope: !449)
!453 = !DILocation(line: 1156, column: 3, scope: !449)
!454 = distinct !DISubprogram(name: "writer11", scope: !3, file: !3, line: 1159, type: !398, scopeLine: 1159, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!455 = !DILocalVariable(name: "unused", arg: 1, scope: !454, file: !3, line: 1159, type: !400)
!456 = !DILocation(line: 1159, column: 22, scope: !454)
!457 = !DILocation(line: 1160, column: 3, scope: !454)
!458 = !DILocation(line: 1161, column: 3, scope: !454)
!459 = distinct !DISubprogram(name: "writer12", scope: !3, file: !3, line: 1164, type: !398, scopeLine: 1164, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!460 = !DILocalVariable(name: "unused", arg: 1, scope: !459, file: !3, line: 1164, type: !400)
!461 = !DILocation(line: 1164, column: 22, scope: !459)
!462 = !DILocation(line: 1165, column: 3, scope: !459)
!463 = !DILocation(line: 1166, column: 3, scope: !459)
!464 = distinct !DISubprogram(name: "writer13", scope: !3, file: !3, line: 1169, type: !398, scopeLine: 1169, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!465 = !DILocalVariable(name: "unused", arg: 1, scope: !464, file: !3, line: 1169, type: !400)
!466 = !DILocation(line: 1169, column: 22, scope: !464)
!467 = !DILocation(line: 1170, column: 3, scope: !464)
!468 = !DILocation(line: 1171, column: 3, scope: !464)
!469 = distinct !DISubprogram(name: "writer14", scope: !3, file: !3, line: 1174, type: !398, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!470 = !DILocalVariable(name: "unused", arg: 1, scope: !469, file: !3, line: 1174, type: !400)
!471 = !DILocation(line: 1174, column: 22, scope: !469)
!472 = !DILocation(line: 1175, column: 3, scope: !469)
!473 = !DILocation(line: 1176, column: 3, scope: !469)
!474 = distinct !DISubprogram(name: "writer15", scope: !3, file: !3, line: 1179, type: !398, scopeLine: 1179, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!475 = !DILocalVariable(name: "unused", arg: 1, scope: !474, file: !3, line: 1179, type: !400)
!476 = !DILocation(line: 1179, column: 22, scope: !474)
!477 = !DILocation(line: 1180, column: 3, scope: !474)
!478 = !DILocation(line: 1181, column: 3, scope: !474)
!479 = distinct !DISubprogram(name: "writer16", scope: !3, file: !3, line: 1184, type: !398, scopeLine: 1184, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!480 = !DILocalVariable(name: "unused", arg: 1, scope: !479, file: !3, line: 1184, type: !400)
!481 = !DILocation(line: 1184, column: 22, scope: !479)
!482 = !DILocation(line: 1185, column: 3, scope: !479)
!483 = !DILocation(line: 1186, column: 3, scope: !479)
!484 = distinct !DISubprogram(name: "writer17", scope: !3, file: !3, line: 1189, type: !398, scopeLine: 1189, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!485 = !DILocalVariable(name: "unused", arg: 1, scope: !484, file: !3, line: 1189, type: !400)
!486 = !DILocation(line: 1189, column: 22, scope: !484)
!487 = !DILocation(line: 1190, column: 3, scope: !484)
!488 = !DILocation(line: 1191, column: 3, scope: !484)
!489 = distinct !DISubprogram(name: "writer18", scope: !3, file: !3, line: 1194, type: !398, scopeLine: 1194, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!490 = !DILocalVariable(name: "unused", arg: 1, scope: !489, file: !3, line: 1194, type: !400)
!491 = !DILocation(line: 1194, column: 22, scope: !489)
!492 = !DILocation(line: 1195, column: 3, scope: !489)
!493 = !DILocation(line: 1196, column: 3, scope: !489)
!494 = distinct !DISubprogram(name: "writer19", scope: !3, file: !3, line: 1199, type: !398, scopeLine: 1199, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!495 = !DILocalVariable(name: "unused", arg: 1, scope: !494, file: !3, line: 1199, type: !400)
!496 = !DILocation(line: 1199, column: 22, scope: !494)
!497 = !DILocation(line: 1200, column: 3, scope: !494)
!498 = !DILocation(line: 1201, column: 3, scope: !494)
!499 = distinct !DISubprogram(name: "writer20", scope: !3, file: !3, line: 1204, type: !398, scopeLine: 1204, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!500 = !DILocalVariable(name: "unused", arg: 1, scope: !499, file: !3, line: 1204, type: !400)
!501 = !DILocation(line: 1204, column: 22, scope: !499)
!502 = !DILocation(line: 1205, column: 3, scope: !499)
!503 = !DILocation(line: 1206, column: 3, scope: !499)
!504 = distinct !DISubprogram(name: "writer21", scope: !3, file: !3, line: 1209, type: !398, scopeLine: 1209, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!505 = !DILocalVariable(name: "unused", arg: 1, scope: !504, file: !3, line: 1209, type: !400)
!506 = !DILocation(line: 1209, column: 22, scope: !504)
!507 = !DILocation(line: 1210, column: 3, scope: !504)
!508 = !DILocation(line: 1211, column: 3, scope: !504)
!509 = distinct !DISubprogram(name: "writer22", scope: !3, file: !3, line: 1214, type: !398, scopeLine: 1214, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!510 = !DILocalVariable(name: "unused", arg: 1, scope: !509, file: !3, line: 1214, type: !400)
!511 = !DILocation(line: 1214, column: 22, scope: !509)
!512 = !DILocation(line: 1215, column: 3, scope: !509)
!513 = !DILocation(line: 1216, column: 3, scope: !509)
!514 = distinct !DISubprogram(name: "writer23", scope: !3, file: !3, line: 1219, type: !398, scopeLine: 1219, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!515 = !DILocalVariable(name: "unused", arg: 1, scope: !514, file: !3, line: 1219, type: !400)
!516 = !DILocation(line: 1219, column: 22, scope: !514)
!517 = !DILocation(line: 1220, column: 3, scope: !514)
!518 = !DILocation(line: 1221, column: 3, scope: !514)
!519 = distinct !DISubprogram(name: "writer24", scope: !3, file: !3, line: 1224, type: !398, scopeLine: 1224, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!520 = !DILocalVariable(name: "unused", arg: 1, scope: !519, file: !3, line: 1224, type: !400)
!521 = !DILocation(line: 1224, column: 22, scope: !519)
!522 = !DILocation(line: 1225, column: 3, scope: !519)
!523 = !DILocation(line: 1226, column: 3, scope: !519)
!524 = distinct !DISubprogram(name: "writer25", scope: !3, file: !3, line: 1229, type: !398, scopeLine: 1229, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!525 = !DILocalVariable(name: "unused", arg: 1, scope: !524, file: !3, line: 1229, type: !400)
!526 = !DILocation(line: 1229, column: 22, scope: !524)
!527 = !DILocation(line: 1230, column: 3, scope: !524)
!528 = !DILocation(line: 1231, column: 3, scope: !524)
!529 = distinct !DISubprogram(name: "writer26", scope: !3, file: !3, line: 1234, type: !398, scopeLine: 1234, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!530 = !DILocalVariable(name: "unused", arg: 1, scope: !529, file: !3, line: 1234, type: !400)
!531 = !DILocation(line: 1234, column: 22, scope: !529)
!532 = !DILocation(line: 1235, column: 3, scope: !529)
!533 = !DILocation(line: 1236, column: 3, scope: !529)
!534 = distinct !DISubprogram(name: "writer27", scope: !3, file: !3, line: 1239, type: !398, scopeLine: 1239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!535 = !DILocalVariable(name: "unused", arg: 1, scope: !534, file: !3, line: 1239, type: !400)
!536 = !DILocation(line: 1239, column: 22, scope: !534)
!537 = !DILocation(line: 1240, column: 3, scope: !534)
!538 = !DILocation(line: 1241, column: 3, scope: !534)
!539 = distinct !DISubprogram(name: "writer28", scope: !3, file: !3, line: 1244, type: !398, scopeLine: 1244, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!540 = !DILocalVariable(name: "unused", arg: 1, scope: !539, file: !3, line: 1244, type: !400)
!541 = !DILocation(line: 1244, column: 22, scope: !539)
!542 = !DILocation(line: 1245, column: 3, scope: !539)
!543 = !DILocation(line: 1246, column: 3, scope: !539)
!544 = distinct !DISubprogram(name: "writer29", scope: !3, file: !3, line: 1249, type: !398, scopeLine: 1249, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!545 = !DILocalVariable(name: "unused", arg: 1, scope: !544, file: !3, line: 1249, type: !400)
!546 = !DILocation(line: 1249, column: 22, scope: !544)
!547 = !DILocation(line: 1250, column: 3, scope: !544)
!548 = !DILocation(line: 1251, column: 3, scope: !544)
!549 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 1253, type: !157, scopeLine: 1253, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!550 = !DILocation(line: 1254, column: 10, scope: !549)
!551 = !DILocation(line: 1255, column: 16, scope: !549)
!552 = !DILocation(line: 1256, column: 26, scope: !549)
!553 = !DILocation(line: 1257, column: 26, scope: !549)
!554 = !DILocation(line: 1258, column: 26, scope: !549)
!555 = !DILocation(line: 1259, column: 26, scope: !549)
!556 = !DILocation(line: 1260, column: 1, scope: !549)
!557 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 1262, type: !558, scopeLine: 1262, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!558 = !DISubroutineType(types: !559)
!559 = !{!10}
!560 = !DILocation(line: 1264, column: 9, scope: !557)
!561 = !DILocation(line: 1265, column: 16, scope: !557)
!562 = !DILocation(line: 1266, column: 26, scope: !557)
!563 = !DILocation(line: 1267, column: 26, scope: !557)
!564 = !DILocation(line: 1268, column: 26, scope: !557)
!565 = !DILocation(line: 1269, column: 26, scope: !557)
!566 = !DILocation(line: 1271, column: 3, scope: !557)
