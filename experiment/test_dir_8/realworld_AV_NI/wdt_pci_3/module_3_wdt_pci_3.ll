; ModuleID = 'module_2_wdt_pci_3.ll'
source_filename = "wdt_pci_3.c"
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
@test_global_var1 = dso_local global i32 0, align 4, !dbg !58
@count = dso_local global i32 0, align 4, !dbg !49
@cnt1 = dso_local global i32 0, align 4, !dbg !33
@cnt2 = dso_local global i32 0, align 4, !dbg !35
@test_global_condition1 = dso_local global i32 0, align 4, !dbg !64
@test_global_var2 = dso_local global i32 0, align 4, !dbg !60
@cnt5 = dso_local global i32 0, align 4, !dbg !41
@test_global_condition3 = dso_local global i32 0, align 4, !dbg !68
@test_global_condition4 = dso_local global i32 0, align 4, !dbg !70
@cnt8 = dso_local global i32 0, align 4, !dbg !47
@cnt3 = dso_local global i32 0, align 4, !dbg !37
@test_global_var3 = dso_local global i32 0, align 4, !dbg !62
@cnt4 = dso_local global i32 0, align 4, !dbg !39
@cnt6 = dso_local global i32 0, align 4, !dbg !43
@cnt7 = dso_local global i32 0, align 4, !dbg !45
@test_global_condition2 = dso_local global i32 0, align 4, !dbg !66
@jiffies = dso_local global i64 0, align 8, !dbg !15
@dev_count = dso_local global i32 0, align 4, !dbg !18
@io = dso_local global i32 0, align 4, !dbg !27
@irq = dso_local global i32 0, align 4, !dbg !29
@buf = dso_local global i32 0, align 4, !dbg !51
@test_global_array = dso_local global [10000 x i32] zeroinitializer, align 16, !dbg !53
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [8 x void ()*] [void ()* @closer1, void ()* @closer2, void ()* @closer3, void ()* @closer4, void ()* @writer1, void ()* @writer2, void ()* @writer3, void ()* @writer4]
@__thread_functions__ = constant void ()** getelementptr inbounds ([8 x void ()*], [8 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 8
@__thread_priorities_internal_array = private constant [8 x i32] [i32 5, i32 3, i32 2, i32 1, i32 2, i32 2, i32 3, i32 4]
@__thread_priorities__ = constant i32* getelementptr inbounds ([8 x i32], [8 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_lock(i32 %l) #0 !dbg !76 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !79, metadata !DIExpression()), !dbg !80
  br label %do.body, !dbg !81

do.body:                                          ; preds = %entry
  br label %while.cond, !dbg !82

while.cond:                                       ; preds = %while.body, %do.body
  %0 = load i32, i32* %l.addr, align 4, !dbg !84
  %tobool = icmp ne i32 %0, 0, !dbg !82
  br i1 %tobool, label %while.body, label %while.end, !dbg !82

while.body:                                       ; preds = %while.cond
  br label %while.cond, !dbg !82, !llvm.loop !85

while.end:                                        ; preds = %while.cond
  br label %do.end, !dbg !88

do.end:                                           ; preds = %while.end
  ret void, !dbg !89
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_unlock(i32 %l) #0 !dbg !90 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !91, metadata !DIExpression()), !dbg !92
  br label %do.body, !dbg !93

do.body:                                          ; preds = %entry
  store i32 0, i32* %l.addr, align 4, !dbg !94
  br label %do.end, !dbg !96

do.end:                                           ; preds = %do.body
  ret void, !dbg !97
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @outb(i32 %v, i32 %l) #0 !dbg !98 {
entry:
  %v.addr = alloca i32, align 4
  %l.addr = alloca i32, align 4
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !101, metadata !DIExpression()), !dbg !102
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !103, metadata !DIExpression()), !dbg !104
  br label %do.body, !dbg !105

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %v.addr, align 4, !dbg !106
  store i32 %0, i32* %l.addr, align 4, !dbg !108
  br label %do.end, !dbg !109

do.end:                                           ; preds = %do.body
  ret void, !dbg !110
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @udelay(i32 %t) #0 !dbg !111 {
entry:
  %t.addr = alloca i32, align 4
  store i32 %t, i32* %t.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %t.addr, metadata !112, metadata !DIExpression()), !dbg !113
  br label %do.body, !dbg !114

do.body:                                          ; preds = %entry
  br label %do.end, !dbg !115

do.end:                                           ; preds = %do.body
  ret void, !dbg !117
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @clear_bit(i32 %unused, i32 %v) #0 !dbg !118 {
entry:
  %unused.addr = alloca i32, align 4
  %v.addr = alloca i32, align 4
  store i32 %unused, i32* %unused.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %unused.addr, metadata !119, metadata !DIExpression()), !dbg !120
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !121, metadata !DIExpression()), !dbg !122
  br label %do.body, !dbg !123

do.body:                                          ; preds = %entry
  store i32 0, i32* %v.addr, align 4, !dbg !124
  br label %do.end, !dbg !126

do.end:                                           ; preds = %do.body
  ret void, !dbg !127
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @up(i32 %a) #0 !dbg !128 {
entry:
  %a.addr = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !129, metadata !DIExpression()), !dbg !130
  br label %do.body, !dbg !131

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %a.addr, align 4, !dbg !132
  %add = add nsw i32 %0, 1, !dbg !132
  store i32 %add, i32* %a.addr, align 4, !dbg !132
  br label %do.end, !dbg !134

do.end:                                           ; preds = %do.body
  ret void, !dbg !135
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdt_ctr_mode(i32 %ctr, i32 %mode) #0 !dbg !136 {
entry:
  %ctr.addr = alloca i32, align 4
  %mode.addr = alloca i32, align 4
  store i32 %ctr, i32* %ctr.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %ctr.addr, metadata !137, metadata !DIExpression()), !dbg !138
  store i32 %mode, i32* %mode.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %mode.addr, metadata !139, metadata !DIExpression()), !dbg !140
  br label %do.body, !dbg !141

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %ctr.addr, align 4, !dbg !142
  %mul = mul nsw i32 %0, 2, !dbg !144
  %mul1 = mul nsw i32 %mul, 2, !dbg !145
  %mul2 = mul nsw i32 %mul1, 2, !dbg !146
  %mul3 = mul nsw i32 %mul2, 2, !dbg !147
  %mul4 = mul nsw i32 %mul3, 2, !dbg !148
  %mul5 = mul nsw i32 %mul4, 2, !dbg !149
  %1 = load i32, i32* %ctr.addr, align 4, !dbg !150
  call void @outb(i32 %1, i32 0), !dbg !150
  br label %do.end, !dbg !151

do.end:                                           ; preds = %do.body
  ret void, !dbg !152
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdt_ctr_load(i32 %ctr, i32 %val) #0 !dbg !153 {
entry:
  %ctr.addr = alloca i32, align 4
  %val.addr = alloca i32, align 4
  store i32 %ctr, i32* %ctr.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %ctr.addr, metadata !154, metadata !DIExpression()), !dbg !155
  store i32 %val, i32* %val.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %val.addr, metadata !156, metadata !DIExpression()), !dbg !157
  br label %do.body, !dbg !158

do.body:                                          ; preds = %entry
  br label %do.end, !dbg !159

do.end:                                           ; preds = %do.body
  ret void, !dbg !161
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_stop() #0 !dbg !162 {
entry:
  br label %do.body, !dbg !165

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @wdtpci_lock, align 4, !dbg !166
  call void @spin_lock(i32 %0), !dbg !168
  %1 = load i8, i8* @wdt_dc_port, align 1, !dbg !169
  call void @wdt_ctr_load(i32 2, i32 0), !dbg !170
  %2 = load i32, i32* @wdtpci_lock, align 4, !dbg !171
  call void @spin_unlock(i32 %2), !dbg !172
  br label %do.end, !dbg !173

do.end:                                           ; preds = %do.body
  ret void, !dbg !174
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_ping() #0 !dbg !175 {
entry:
  br label %do.body, !dbg !176

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @wdtpci_lock, align 4, !dbg !177
  call void @spin_lock(i32 %0), !dbg !179
  %1 = load i8, i8* @wdt_dc_port, align 1, !dbg !180
  call void @wdt_ctr_mode(i32 1, i32 2), !dbg !181
  %2 = load i32, i32* @wd_heartbeat, align 4, !dbg !182
  call void @wdt_ctr_load(i32 1, i32 %2), !dbg !183
  %3 = load i8, i8* @wdt_dc_port, align 1, !dbg !184
  %conv = sext i8 %3 to i32, !dbg !184
  call void @outb(i32 0, i32 %conv), !dbg !184
  %4 = load i32, i32* @wdtpci_lock, align 4, !dbg !185
  call void @spin_unlock(i32 %4), !dbg !186
  br label %do.end, !dbg !187

do.end:                                           ; preds = %do.body
  ret void, !dbg !188
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_write(i32 %count) #0 !dbg !189 {
entry:
  %count.addr = alloca i32, align 4
  store i32 %count, i32* %count.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addr, metadata !190, metadata !DIExpression()), !dbg !191
  br label %do.body, !dbg !192

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %count.addr, align 4, !dbg !193
  %tobool = icmp ne i32 %0, 0, !dbg !193
  br i1 %tobool, label %if.then, label %if.end6, !dbg !196

if.then:                                          ; preds = %do.body
  %1 = load i32, i32* @nowayout, align 4, !dbg !197
  %tobool1 = icmp ne i32 %1, 0, !dbg !197
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !200

if.then2:                                         ; preds = %if.then
  store i32 0, i32* @expect_close, align 4, !dbg !201
  %2 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !203
  %conv = sext i8 %2 to i32, !dbg !203
  %cmp = icmp eq i32 %conv, 86, !dbg !205
  br i1 %cmp, label %if.then4, label %if.end, !dbg !206

if.then4:                                         ; preds = %if.then2
  store i32 42, i32* @expect_close, align 4, !dbg !207
  br label %if.end, !dbg !209

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !210

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !211

if.end6:                                          ; preds = %if.end5, %do.body
  br label %do.end, !dbg !212

do.end:                                           ; preds = %if.end6
  ret void, !dbg !213
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_release() #0 !dbg !214 {
entry:
  br label %do.body, !dbg !215

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @expect_close, align 4, !dbg !216
  %cmp = icmp ne i32 %0, 42, !dbg !219
  br i1 %cmp, label %if.then, label %if.else, !dbg !220

if.then:                                          ; preds = %do.body
  br label %if.end, !dbg !221

if.else:                                          ; preds = %do.body
  call void @wdtpci_stop(), !dbg !223
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  store i32 0, i32* @expect_close, align 4, !dbg !225
  %1 = load i32, i32* @open_sem, align 4, !dbg !226
  call void @up(i32 %1), !dbg !227
  br label %do.end, !dbg !228

do.end:                                           ; preds = %if.end
  ret void, !dbg !229
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer1() #0 !dbg !230 {
entry:
  call void @_sym_notify_basic_block(i64 117406528), !dbg !231
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i8* null, i1 true), !dbg !231
  call void @__schedule__(i32 31, i32 987, i32 0, i32 1, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !231
  store i32 1, i32* @test_global_var1, align 4, !dbg !231
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !232
  call void @__schedule__(i32 32, i32 988, i32 0, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !232
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !232
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !233
  call void @__schedule__(i32 33, i32 989, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !233
  store i32 42, i32* @expect_close, align 4, !dbg !233
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !234
  call void @__schedule__(i32 34, i32 990, i32 0, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !234
  store i32 1, i32* @count, align 4, !dbg !234
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !235
  call void @__schedule__(i32 35, i32 992, i32 0, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !235
  %1 = load i32, i32* @count, align 4, !dbg !235
  %2 = icmp eq i8* null, %0, !dbg !235
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !235

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !235
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !235
  br label %entry.split.split, !dbg !235

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !235
  %tobool = icmp ne i32 %1, 0, !dbg !235
  %6 = icmp eq i8* null, %5, !dbg !237
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !237

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 117409744, i32 0, i32 0, i32 992), !dbg !237
  br label %entry.split.split.split.split, !dbg !237

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !237

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117407168), !dbg !238
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !238
  call void @__schedule__(i32 36, i32 993, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !238
  %8 = load i32, i32* @nowayout, align 4, !dbg !238
  %9 = icmp eq i8* null, %7, !dbg !238
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !238

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !238
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !238
  br label %if.then.split.split, !dbg !238

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !238
  %tobool1 = icmp ne i32 %8, 0, !dbg !238
  %13 = icmp eq i8* null, %12, !dbg !241
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !241

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 117410272, i32 1, i32 0, i32 993), !dbg !241
  br label %if.then.split.split.split.split, !dbg !241

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !241

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117407248), !dbg !242
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !242
  call void @__schedule__(i32 37, i32 998, i32 0, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !242
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !242
  %16 = icmp eq i8* null, %14, !dbg !242
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !242

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !242
  br label %if.then2.split.split, !dbg !242

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !242
  %conv = sext i8 %15 to i32, !dbg !242
  %19 = icmp eq i8* null, %18, !dbg !245
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !245

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !245
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !245
  br label %if.then2.split.split.split.split, !dbg !245

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !245
  %cmp = icmp ne i32 %conv, 86, !dbg !245
  %23 = icmp eq i8* null, %22, !dbg !246
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !246

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 117410960, i32 2, i32 0, i32 998), !dbg !246
  br label %if.then2.split.split.split.split.split.split, !dbg !246

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !246

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117407328), !dbg !247
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !247
  call void @__schedule__(i32 38, i32 999, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !247
  store i32 0, i32* @expect_close, align 4, !dbg !247
  br label %if.end, !dbg !249

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117407408), !dbg !250
  br label %if.end5, !dbg !250

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117407488), !dbg !251
  br label %if.end6, !dbg !251

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117407568), !dbg !252
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !252
  call void @__schedule__(i32 39, i32 1005, i32 0, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !252
  %25 = load i32, i32* @expect_close, align 4, !dbg !252
  %26 = icmp eq i8* null, %24, !dbg !254
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !254

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !254
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !254
  br label %if.end6.split.split, !dbg !254

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !254
  %cmp7 = icmp ne i32 %25, 42, !dbg !254
  %30 = icmp eq i8* null, %29, !dbg !255
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !255

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 117412208, i32 3, i32 0, i32 1005), !dbg !255
  br label %if.end6.split.split.split.split, !dbg !255

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !255

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 117407648), !dbg !256
  br label %if.end10, !dbg !256

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 117407728)
  br label %if.end10

if.end10:                                         ; preds = %if.else, %if.then9
  call void @_sym_notify_basic_block(i64 117407808), !dbg !258
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !258
  call void @__schedule__(i32 40, i32 1011, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !258
  store i32 0, i32* @expect_close, align 4, !dbg !258
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !259
  call void @__schedule__(i32 41, i32 1013, i32 0, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !259
  %32 = load i32, i32* @cnt1, align 4, !dbg !259
  %33 = icmp eq i8* null, %31, !dbg !259
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !259

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !259
  %35 = call i8* @_sym_build_add(i8* %31, i8* %34), !dbg !259
  br label %if.end10.split.split, !dbg !259

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !259
  %inc = add nsw i32 %32, 1, !dbg !259
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %36, i1 true), !dbg !259
  call void @__schedule__(i32 42, i32 1013, i32 0, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !259
  store i32 %inc, i32* @cnt1, align 4, !dbg !259
  call void @__schedule__(i32 -1, i32 1016, i32 0, i32 3, i8* null, i32 -1), !dbg !260
  ret void, !dbg !260
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer2() #0 !dbg !261 {
entry:
  call void @_sym_notify_basic_block(i64 117413296)
  %reader = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !262
  call void @__schedule__(i32 43, i32 1021, i32 1, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !262
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !262
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !263
  call void @__schedule__(i32 44, i32 1022, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !263
  store i32 42, i32* @expect_close, align 4, !dbg !263
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !264
  call void @__schedule__(i32 45, i32 1023, i32 1, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !264
  store i32 1, i32* @count, align 4, !dbg !264
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !265
  call void @__schedule__(i32 46, i32 1025, i32 1, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !265
  %1 = load i32, i32* @count, align 4, !dbg !265
  %2 = icmp eq i8* null, %0, !dbg !265
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !265

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !265
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !265
  br label %entry.split.split, !dbg !265

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !265
  %tobool = icmp ne i32 %1, 0, !dbg !265
  %6 = icmp eq i8* null, %5, !dbg !267
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !267

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 117417680, i32 4, i32 1, i32 1025), !dbg !267
  br label %entry.split.split.split.split, !dbg !267

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !267

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117414720), !dbg !268
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !268
  call void @__schedule__(i32 47, i32 1026, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !268
  %8 = load i32, i32* @nowayout, align 4, !dbg !268
  %9 = icmp eq i8* null, %7, !dbg !268
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !268

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !268
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !268
  br label %if.then.split.split, !dbg !268

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !268
  %tobool1 = icmp ne i32 %8, 0, !dbg !268
  %13 = icmp eq i8* null, %12, !dbg !271
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !271

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 117418208, i32 5, i32 1, i32 1026), !dbg !271
  br label %if.then.split.split.split.split, !dbg !271

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !271

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117414800), !dbg !272
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !272
  call void @__schedule__(i32 48, i32 1031, i32 1, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !272
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !272
  %16 = icmp eq i8* null, %14, !dbg !272
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !272

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !272
  br label %if.then2.split.split, !dbg !272

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !272
  %conv = sext i8 %15 to i32, !dbg !272
  %19 = icmp eq i8* null, %18, !dbg !275
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !275

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !275
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !275
  br label %if.then2.split.split.split.split, !dbg !275

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !275
  %cmp = icmp ne i32 %conv, 86, !dbg !275
  %23 = icmp eq i8* null, %22, !dbg !276
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !276

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 117418896, i32 6, i32 1, i32 1031), !dbg !276
  br label %if.then2.split.split.split.split.split.split, !dbg !276

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !276

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117414880), !dbg !277
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !277
  call void @__schedule__(i32 49, i32 1032, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !277
  store i32 0, i32* @expect_close, align 4, !dbg !277
  br label %if.end, !dbg !279

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117414960), !dbg !280
  br label %if.end5, !dbg !280

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117415040), !dbg !281
  br label %if.end6, !dbg !281

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117415120), !dbg !282
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !282
  call void @__schedule__(i32 50, i32 1038, i32 1, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !282
  %25 = load i32, i32* @expect_close, align 4, !dbg !282
  %26 = icmp eq i8* null, %24, !dbg !284
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !284

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !284
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !284
  br label %if.end6.split.split, !dbg !284

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !284
  %cmp7 = icmp ne i32 %25, 42, !dbg !284
  %30 = icmp eq i8* null, %29, !dbg !285
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !285

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 117420144, i32 7, i32 1, i32 1038), !dbg !285
  br label %if.end6.split.split.split.split, !dbg !285

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !285

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 117415200), !dbg !286
  br label %if.end10, !dbg !286

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 117415280)
  br label %if.end10

if.end10:                                         ; preds = %if.else, %if.then9
  call void @_sym_notify_basic_block(i64 117415360), !dbg !288
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !288
  call void @__schedule__(i32 51, i32 1044, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !288
  store i32 0, i32* @expect_close, align 4, !dbg !288
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !289
  call void @__schedule__(i32 52, i32 1046, i32 1, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !289
  %32 = load i32, i32* @cnt2, align 4, !dbg !289
  %33 = icmp eq i8* null, %31, !dbg !289
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !289

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !289
  %35 = call i8* @_sym_build_add(i8* %31, i8* %34), !dbg !289
  br label %if.end10.split.split, !dbg !289

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !289
  %inc = add nsw i32 %32, 1, !dbg !289
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %36, i1 true), !dbg !289
  call void @__schedule__(i32 53, i32 1046, i32 1, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !289
  store i32 %inc, i32* @cnt2, align 4, !dbg !289
  %37 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i1 true), !dbg !290
  call void @__schedule__(i32 54, i32 1048, i32 1, i32 0, i8* bitcast (i32* @test_global_condition1 to i8*), i32 4), !dbg !290
  %38 = load i32, i32* @test_global_condition1, align 4, !dbg !290
  %39 = icmp eq i8* null, %37, !dbg !292
  br i1 %39, label %if.end10.split.split.split.split, label %if.end10.split.split.split, !dbg !292

if.end10.split.split.split:                       ; preds = %if.end10.split.split
  %40 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !292
  %41 = call i8* @_sym_build_equal(i8* %37, i8* %40), !dbg !292
  br label %if.end10.split.split.split.split, !dbg !292

if.end10.split.split.split.split:                 ; preds = %if.end10.split.split.split, %if.end10.split.split
  %42 = phi i8* [ null, %if.end10.split.split ], [ %41, %if.end10.split.split.split ], !dbg !292
  %cmp11 = icmp eq i32 %38, 1, !dbg !292
  %43 = icmp eq i8* null, %42, !dbg !293
  br i1 %43, label %if.end10.split.split.split.split.split.split, label %if.end10.split.split.split.split.split, !dbg !293

if.end10.split.split.split.split.split:           ; preds = %if.end10.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %42, i1 %cmp11, i64 117421776, i32 8, i32 1, i32 1048), !dbg !293
  br label %if.end10.split.split.split.split.split.split, !dbg !293

if.end10.split.split.split.split.split.split:     ; preds = %if.end10.split.split.split.split.split, %if.end10.split.split.split.split
  br i1 %cmp11, label %if.then13, label %if.end14, !dbg !293

if.then13:                                        ; preds = %if.end10.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117415440), !dbg !294
  %44 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !294
  call void @__schedule__(i32 55, i32 1048, i32 1, i32 0, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !294
  %45 = load i32, i32* @test_global_var2, align 4, !dbg !294
  %46 = ptrtoint i32* %reader to i64, !dbg !295
  call void @_sym_write_memory(i64 %46, i64 4, i8* %44, i1 true), !dbg !295
  %47 = bitcast i32* %reader to i8*, !dbg !295
  call void @__schedule__(i32 56, i32 1048, i32 1, i32 1, i8* %47, i32 4), !dbg !295
  store i32 %45, i32* %reader, align 4, !dbg !295
  br label %if.end14, !dbg !296

if.end14:                                         ; preds = %if.then13, %if.end10.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117415520), !dbg !297
  call void @__schedule__(i32 -1, i32 1051, i32 1, i32 3, i8* null, i32 -1), !dbg !297
  ret void, !dbg !297
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer3() #0 !dbg !298 {
entry:
  call void @_sym_notify_basic_block(i64 117422464), !dbg !299
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !299
  call void @__schedule__(i32 57, i32 1057, i32 2, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !299
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !299
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !300
  call void @__schedule__(i32 58, i32 1058, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !300
  store i32 42, i32* @expect_close, align 4, !dbg !300
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !301
  call void @__schedule__(i32 59, i32 1059, i32 2, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !301
  store i32 1, i32* @count, align 4, !dbg !301
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !302
  call void @__schedule__(i32 60, i32 1061, i32 2, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !302
  %1 = load i32, i32* @count, align 4, !dbg !302
  %2 = icmp eq i8* null, %0, !dbg !302
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !302

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !302
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !302
  br label %entry.split.split, !dbg !302

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !302
  %tobool = icmp ne i32 %1, 0, !dbg !302
  %6 = icmp eq i8* null, %5, !dbg !304
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !304

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 117369744, i32 9, i32 2, i32 1061), !dbg !304
  br label %entry.split.split.split.split, !dbg !304

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !304

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117367456), !dbg !305
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !305
  call void @__schedule__(i32 61, i32 1062, i32 2, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !305
  %8 = load i32, i32* @nowayout, align 4, !dbg !305
  %9 = icmp eq i8* null, %7, !dbg !305
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !305

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !305
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !305
  br label %if.then.split.split, !dbg !305

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !305
  %tobool1 = icmp ne i32 %8, 0, !dbg !305
  %13 = icmp eq i8* null, %12, !dbg !308
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !308

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 117370272, i32 10, i32 2, i32 1062), !dbg !308
  br label %if.then.split.split.split.split, !dbg !308

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !308

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117367536), !dbg !309
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !309
  call void @__schedule__(i32 62, i32 1067, i32 2, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !309
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !309
  %16 = icmp eq i8* null, %14, !dbg !309
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !309

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !309
  br label %if.then2.split.split, !dbg !309

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !309
  %conv = sext i8 %15 to i32, !dbg !309
  %19 = icmp eq i8* null, %18, !dbg !312
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !312

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !312
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !312
  br label %if.then2.split.split.split.split, !dbg !312

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !312
  %cmp = icmp ne i32 %conv, 86, !dbg !312
  %23 = icmp eq i8* null, %22, !dbg !313
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !313

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 117431584, i32 11, i32 2, i32 1067), !dbg !313
  br label %if.then2.split.split.split.split.split.split, !dbg !313

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !313

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117367616), !dbg !314
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !314
  call void @__schedule__(i32 63, i32 1068, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !314
  store i32 0, i32* @expect_close, align 4, !dbg !314
  br label %if.end, !dbg !316

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117367696), !dbg !317
  br label %if.end5, !dbg !317

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117367776), !dbg !318
  br label %if.end6, !dbg !318

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117367856), !dbg !319
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !319
  call void @__schedule__(i32 64, i32 1074, i32 2, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !319
  %25 = load i32, i32* @expect_close, align 4, !dbg !319
  %26 = icmp eq i8* null, %24, !dbg !321
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !321

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !321
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !321
  br label %if.end6.split.split, !dbg !321

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !321
  %cmp7 = icmp ne i32 %25, 42, !dbg !321
  %30 = icmp eq i8* null, %29, !dbg !322
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !322

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 117432784, i32 12, i32 2, i32 1074), !dbg !322
  br label %if.end6.split.split.split.split, !dbg !322

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !322

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 117367936), !dbg !323
  br label %if.end10, !dbg !323

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 117368016)
  br label %if.end10

if.end10:                                         ; preds = %if.else, %if.then9
  call void @_sym_notify_basic_block(i64 117368096), !dbg !325
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !325
  call void @__schedule__(i32 65, i32 1080, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !325
  store i32 0, i32* @expect_close, align 4, !dbg !325
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i1 true), !dbg !326
  call void @__schedule__(i32 66, i32 1082, i32 2, i32 0, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !326
  %32 = load i32, i32* @cnt5, align 4, !dbg !326
  %33 = icmp eq i8* null, %31, !dbg !326
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !326

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !326
  %35 = call i8* @_sym_build_add(i8* %31, i8* %34), !dbg !326
  br label %if.end10.split.split, !dbg !326

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !326
  %inc = add nsw i32 %32, 1, !dbg !326
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i8* %36, i1 true), !dbg !326
  call void @__schedule__(i32 67, i32 1082, i32 2, i32 1, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !326
  store i32 %inc, i32* @cnt5, align 4, !dbg !326
  call void @__schedule__(i32 -1, i32 1085, i32 2, i32 3, i8* null, i32 -1), !dbg !327
  ret void, !dbg !327
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer4() #0 !dbg !328 {
entry:
  call void @_sym_notify_basic_block(i64 117433872), !dbg !329
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !329
  call void @__schedule__(i32 68, i32 1089, i32 3, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !329
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !329
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !330
  call void @__schedule__(i32 69, i32 1090, i32 3, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !330
  store i32 42, i32* @expect_close, align 4, !dbg !330
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !331
  call void @__schedule__(i32 70, i32 1091, i32 3, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !331
  store i32 1, i32* @count, align 4, !dbg !331
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !332
  call void @__schedule__(i32 71, i32 1093, i32 3, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !332
  %1 = load i32, i32* @count, align 4, !dbg !332
  %2 = icmp eq i8* null, %0, !dbg !332
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !332

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !332
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !332
  br label %entry.split.split, !dbg !332

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !332
  %tobool = icmp ne i32 %1, 0, !dbg !332
  %6 = icmp eq i8* null, %5, !dbg !334
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !334

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 117438160, i32 13, i32 3, i32 1093), !dbg !334
  br label %entry.split.split.split.split, !dbg !334

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !334

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117435312), !dbg !335
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !335
  call void @__schedule__(i32 72, i32 1094, i32 3, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !335
  %8 = load i32, i32* @nowayout, align 4, !dbg !335
  %9 = icmp eq i8* null, %7, !dbg !335
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !335

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !335
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !335
  br label %if.then.split.split, !dbg !335

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !335
  %tobool1 = icmp ne i32 %8, 0, !dbg !335
  %13 = icmp eq i8* null, %12, !dbg !338
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !338

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 117438688, i32 14, i32 3, i32 1094), !dbg !338
  br label %if.then.split.split.split.split, !dbg !338

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !338

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117435392), !dbg !339
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !339
  call void @__schedule__(i32 73, i32 1099, i32 3, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !339
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !339
  %16 = icmp eq i8* null, %14, !dbg !339
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !339

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !339
  br label %if.then2.split.split, !dbg !339

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !339
  %conv = sext i8 %15 to i32, !dbg !339
  %19 = icmp eq i8* null, %18, !dbg !342
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !342

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !342
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !342
  br label %if.then2.split.split.split.split, !dbg !342

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !342
  %cmp = icmp ne i32 %conv, 86, !dbg !342
  %23 = icmp eq i8* null, %22, !dbg !343
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !343

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 117439376, i32 15, i32 3, i32 1099), !dbg !343
  br label %if.then2.split.split.split.split.split.split, !dbg !343

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !343

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117435472), !dbg !344
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !344
  call void @__schedule__(i32 74, i32 1100, i32 3, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !344
  store i32 0, i32* @expect_close, align 4, !dbg !344
  br label %if.end, !dbg !346

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117435552), !dbg !347
  br label %if.end5, !dbg !347

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117435632), !dbg !348
  br label %if.end6, !dbg !348

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117435712), !dbg !349
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !349
  call void @__schedule__(i32 75, i32 1106, i32 3, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !349
  %25 = load i32, i32* @expect_close, align 4, !dbg !349
  %26 = icmp eq i8* null, %24, !dbg !351
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !351

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !351
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !351
  br label %if.end6.split.split, !dbg !351

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !351
  %cmp7 = icmp ne i32 %25, 42, !dbg !351
  %30 = icmp eq i8* null, %29, !dbg !352
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !352

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 117440624, i32 16, i32 3, i32 1106), !dbg !352
  br label %if.end6.split.split.split.split, !dbg !352

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !352

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 117435792), !dbg !353
  br label %if.end10, !dbg !353

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 117435872)
  br label %if.end10

if.end10:                                         ; preds = %if.else, %if.then9
  call void @_sym_notify_basic_block(i64 117435952), !dbg !355
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i1 true), !dbg !355
  call void @__schedule__(i32 76, i32 1111, i32 3, i32 0, i8* bitcast (i32* @test_global_condition3 to i8*), i32 4), !dbg !355
  %32 = load i32, i32* @test_global_condition3, align 4, !dbg !355
  %33 = icmp eq i8* null, %31, !dbg !357
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !357

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !357
  %35 = call i8* @_sym_build_equal(i8* %31, i8* %34), !dbg !357
  br label %if.end10.split.split, !dbg !357

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !357
  %cmp11 = icmp eq i32 %32, 1, !dbg !357
  %37 = icmp eq i8* null, %36, !dbg !358
  br i1 %37, label %if.end10.split.split.split.split, label %if.end10.split.split.split, !dbg !358

if.end10.split.split.split:                       ; preds = %if.end10.split.split
  call void @_sym_push_path_constraint_schedule(i8* %36, i1 %cmp11, i64 117441472, i32 17, i32 3, i32 1111), !dbg !358
  br label %if.end10.split.split.split.split, !dbg !358

if.end10.split.split.split.split:                 ; preds = %if.end10.split.split.split, %if.end10.split.split
  br i1 %cmp11, label %if.then13, label %if.end14, !dbg !358

if.then13:                                        ; preds = %if.end10.split.split.split.split
  call void @_sym_notify_basic_block(i64 117436032), !dbg !359
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i8* null, i1 true), !dbg !359
  call void @__schedule__(i32 77, i32 1111, i32 3, i32 1, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !359
  store i32 1, i32* @test_global_var2, align 4, !dbg !359
  br label %if.end14, !dbg !360

if.end14:                                         ; preds = %if.then13, %if.end10.split.split.split.split
  call void @_sym_notify_basic_block(i64 117436112), !dbg !361
  %38 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i1 true), !dbg !361
  call void @__schedule__(i32 78, i32 1112, i32 3, i32 0, i8* bitcast (i32* @test_global_condition4 to i8*), i32 4), !dbg !361
  %39 = load i32, i32* @test_global_condition4, align 4, !dbg !361
  %40 = icmp eq i8* null, %38, !dbg !363
  br i1 %40, label %if.end14.split.split, label %if.end14.split, !dbg !363

if.end14.split:                                   ; preds = %if.end14
  %41 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !363
  %42 = call i8* @_sym_build_equal(i8* %38, i8* %41), !dbg !363
  br label %if.end14.split.split, !dbg !363

if.end14.split.split:                             ; preds = %if.end14.split, %if.end14
  %43 = phi i8* [ null, %if.end14 ], [ %42, %if.end14.split ], !dbg !363
  %cmp15 = icmp eq i32 %39, 1, !dbg !363
  %44 = icmp eq i8* null, %43, !dbg !364
  br i1 %44, label %if.end14.split.split.split.split, label %if.end14.split.split.split, !dbg !364

if.end14.split.split.split:                       ; preds = %if.end14.split.split
  call void @_sym_push_path_constraint_schedule(i8* %43, i1 %cmp15, i64 117404688, i32 18, i32 3, i32 1112), !dbg !364
  br label %if.end14.split.split.split.split, !dbg !364

if.end14.split.split.split.split:                 ; preds = %if.end14.split.split.split, %if.end14.split.split
  br i1 %cmp15, label %if.then17, label %if.end18, !dbg !364

if.then17:                                        ; preds = %if.end14.split.split.split.split
  call void @_sym_notify_basic_block(i64 117436192), !dbg !365
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i8* null, i1 true), !dbg !365
  call void @__schedule__(i32 79, i32 1112, i32 3, i32 1, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !365
  store i32 1, i32* @test_global_var2, align 4, !dbg !365
  br label %if.end18, !dbg !366

if.end18:                                         ; preds = %if.then17, %if.end14.split.split.split.split
  call void @_sym_notify_basic_block(i64 117436272), !dbg !367
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !367
  call void @__schedule__(i32 80, i32 1113, i32 3, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !367
  store i32 0, i32* @expect_close, align 4, !dbg !367
  %45 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt8 to i64), i64 4, i1 true), !dbg !368
  call void @__schedule__(i32 81, i32 1115, i32 3, i32 0, i8* bitcast (i32* @cnt8 to i8*), i32 4), !dbg !368
  %46 = load i32, i32* @cnt8, align 4, !dbg !368
  %47 = icmp eq i8* null, %45, !dbg !368
  br i1 %47, label %if.end18.split.split, label %if.end18.split, !dbg !368

if.end18.split:                                   ; preds = %if.end18
  %48 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !368
  %49 = call i8* @_sym_build_add(i8* %45, i8* %48), !dbg !368
  br label %if.end18.split.split, !dbg !368

if.end18.split.split:                             ; preds = %if.end18.split, %if.end18
  %50 = phi i8* [ null, %if.end18 ], [ %49, %if.end18.split ], !dbg !368
  %inc = add nsw i32 %46, 1, !dbg !368
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt8 to i64), i64 4, i8* %50, i1 true), !dbg !368
  call void @__schedule__(i32 82, i32 1115, i32 3, i32 1, i8* bitcast (i32* @cnt8 to i8*), i32 4), !dbg !368
  store i32 %inc, i32* @cnt8, align 4, !dbg !368
  call void @__schedule__(i32 -1, i32 1118, i32 3, i32 3, i8* null, i32 -1), !dbg !369
  ret void, !dbg !369
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer1() #0 !dbg !370 {
entry:
  call void @_sym_notify_basic_block(i64 117447200)
  %reader1 = alloca i32, align 4
  %reader2 = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !371
  call void @__schedule__(i32 83, i32 1122, i32 4, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !371
  store i32 0, i32* @count, align 4, !dbg !371
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !372
  call void @__schedule__(i32 84, i32 1123, i32 4, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !372
  store i32 0, i32* @expect_close, align 4, !dbg !372
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !373
  call void @__schedule__(i32 85, i32 1125, i32 4, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !373
  %1 = load i32, i32* @count, align 4, !dbg !373
  %2 = icmp eq i8* null, %0, !dbg !373
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !373

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !373
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !373
  br label %entry.split.split, !dbg !373

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !373
  %tobool = icmp ne i32 %1, 0, !dbg !373
  %6 = icmp eq i8* null, %5, !dbg !375
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !375

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 117449728, i32 19, i32 4, i32 1125), !dbg !375
  br label %entry.split.split.split.split, !dbg !375

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !375

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117447344), !dbg !376
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !376
  call void @__schedule__(i32 86, i32 1127, i32 4, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !376
  %8 = load i32, i32* @nowayout, align 4, !dbg !376
  %9 = icmp eq i8* null, %7, !dbg !376
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !376

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !376
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !376
  br label %if.then.split.split, !dbg !376

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !376
  %tobool1 = icmp ne i32 %8, 0, !dbg !376
  %13 = icmp eq i8* null, %12, !dbg !379
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !379

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 117450256, i32 20, i32 4, i32 1127), !dbg !379
  br label %if.then.split.split.split.split, !dbg !379

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !379

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117447424), !dbg !380
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !380
  call void @__schedule__(i32 87, i32 1132, i32 4, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !380
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !380
  %16 = icmp eq i8* null, %14, !dbg !380
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !380

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !380
  br label %if.then2.split.split, !dbg !380

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !380
  %conv = sext i8 %15 to i32, !dbg !380
  %19 = icmp eq i8* null, %18, !dbg !383
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !383

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !383
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !383
  br label %if.then2.split.split.split.split, !dbg !383

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !383
  %cmp = icmp ne i32 %conv, 86, !dbg !383
  %23 = icmp eq i8* null, %22, !dbg !384
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !384

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 117450944, i32 21, i32 4, i32 1132), !dbg !384
  br label %if.then2.split.split.split.split.split.split, !dbg !384

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !384

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117447504), !dbg !385
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !385
  call void @__schedule__(i32 88, i32 1133, i32 4, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !385
  store i32 0, i32* @expect_close, align 4, !dbg !385
  br label %if.end, !dbg !387

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117447584), !dbg !388
  br label %if.end5, !dbg !388

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117447664), !dbg !389
  br label %if.end6, !dbg !389

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117447744), !dbg !390
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !390
  call void @__schedule__(i32 89, i32 1138, i32 4, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !390
  %25 = load i32, i32* @cnt3, align 4, !dbg !390
  %26 = icmp eq i8* null, %24, !dbg !390
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !390

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !390
  %28 = call i8* @_sym_build_add(i8* %24, i8* %27), !dbg !390
  br label %if.end6.split.split, !dbg !390

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !390
  %inc = add nsw i32 %25, 1, !dbg !390
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %29, i1 true), !dbg !390
  call void @__schedule__(i32 90, i32 1138, i32 4, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !390
  store i32 %inc, i32* @cnt3, align 4, !dbg !390
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i8* null, i1 true), !dbg !391
  call void @__schedule__(i32 91, i32 1140, i32 4, i32 1, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !391
  store i32 0, i32* @test_global_var1, align 4, !dbg !391
  %30 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !392
  call void @__schedule__(i32 92, i32 1141, i32 4, i32 0, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !392
  %31 = load i32, i32* @test_global_var1, align 4, !dbg !392
  %32 = ptrtoint i32* %reader1 to i64, !dbg !393
  call void @_sym_write_memory(i64 %32, i64 4, i8* %30, i1 true), !dbg !393
  %33 = bitcast i32* %reader1 to i8*, !dbg !393
  call void @__schedule__(i32 93, i32 1141, i32 4, i32 1, i8* %33, i32 4), !dbg !393
  store i32 %31, i32* %reader1, align 4, !dbg !393
  %34 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !394
  call void @__schedule__(i32 94, i32 1142, i32 4, i32 0, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !394
  %35 = load i32, i32* @test_global_var1, align 4, !dbg !394
  %36 = ptrtoint i32* %reader2 to i64, !dbg !395
  call void @_sym_write_memory(i64 %36, i64 4, i8* %34, i1 true), !dbg !395
  %37 = bitcast i32* %reader2 to i8*, !dbg !395
  call void @__schedule__(i32 95, i32 1142, i32 4, i32 1, i8* %37, i32 4), !dbg !395
  store i32 %35, i32* %reader2, align 4, !dbg !395
  call void @__schedule__(i32 -1, i32 1145, i32 4, i32 3, i8* null, i32 -1), !dbg !396
  ret void, !dbg !396
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer2() #0 !dbg !397 {
entry:
  call void @_sym_notify_basic_block(i64 117453424), !dbg !398
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !398
  call void @__schedule__(i32 96, i32 1150, i32 5, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !398
  store i32 0, i32* @count, align 4, !dbg !398
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !399
  call void @__schedule__(i32 97, i32 1151, i32 5, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !399
  store i32 0, i32* @expect_close, align 4, !dbg !399
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !400
  call void @__schedule__(i32 98, i32 1153, i32 5, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !400
  %1 = load i32, i32* @count, align 4, !dbg !400
  %2 = icmp eq i8* null, %0, !dbg !400
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !400

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !400
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !400
  br label %entry.split.split, !dbg !400

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !400
  %tobool = icmp ne i32 %1, 0, !dbg !400
  %6 = icmp eq i8* null, %5, !dbg !402
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !402

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 117357232, i32 22, i32 5, i32 1153), !dbg !402
  br label %entry.split.split.split.split, !dbg !402

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !402

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117355392), !dbg !403
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !403
  call void @__schedule__(i32 99, i32 1154, i32 5, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !403
  %8 = load i32, i32* @nowayout, align 4, !dbg !403
  %9 = icmp eq i8* null, %7, !dbg !403
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !403

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !403
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !403
  br label %if.then.split.split, !dbg !403

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !403
  %tobool1 = icmp ne i32 %8, 0, !dbg !403
  %13 = icmp eq i8* null, %12, !dbg !406
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !406

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 117357760, i32 23, i32 5, i32 1154), !dbg !406
  br label %if.then.split.split.split.split, !dbg !406

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !406

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117355472), !dbg !407
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !407
  call void @__schedule__(i32 100, i32 1159, i32 5, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !407
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !407
  %16 = icmp eq i8* null, %14, !dbg !407
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !407

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !407
  br label %if.then2.split.split, !dbg !407

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !407
  %conv = sext i8 %15 to i32, !dbg !407
  %19 = icmp eq i8* null, %18, !dbg !410
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !410

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !410
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !410
  br label %if.then2.split.split.split.split, !dbg !410

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !410
  %cmp = icmp ne i32 %conv, 86, !dbg !410
  %23 = icmp eq i8* null, %22, !dbg !411
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !411

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 117460288, i32 24, i32 5, i32 1159), !dbg !411
  br label %if.then2.split.split.split.split.split.split, !dbg !411

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !411

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117355552), !dbg !412
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !412
  call void @__schedule__(i32 101, i32 1160, i32 5, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !412
  store i32 0, i32* @expect_close, align 4, !dbg !412
  br label %if.end, !dbg !414

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117355632), !dbg !415
  br label %if.end5, !dbg !415

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117355712), !dbg !416
  br label %if.end6, !dbg !416

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117355792), !dbg !417
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i1 true), !dbg !417
  call void @__schedule__(i32 102, i32 1164, i32 5, i32 0, i8* bitcast (i32* @test_global_var3 to i8*), i32 4), !dbg !417
  %25 = load i32, i32* @test_global_var3, align 4, !dbg !417
  %26 = icmp eq i8* null, %24, !dbg !417
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !417

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !417
  %28 = call i8* @_sym_build_add(i8* %24, i8* %27), !dbg !417
  br label %if.end6.split.split, !dbg !417

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !417
  %inc = add nsw i32 %25, 1, !dbg !417
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i8* %29, i1 true), !dbg !417
  call void @__schedule__(i32 103, i32 1164, i32 5, i32 1, i8* bitcast (i32* @test_global_var3 to i8*), i32 4), !dbg !417
  store i32 %inc, i32* @test_global_var3, align 4, !dbg !417
  %30 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !418
  call void @__schedule__(i32 104, i32 1165, i32 5, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !418
  %31 = load i32, i32* @cnt4, align 4, !dbg !418
  %32 = icmp eq i8* null, %30, !dbg !418
  br i1 %32, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !418

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  %33 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !418
  %34 = call i8* @_sym_build_add(i8* %30, i8* %33), !dbg !418
  br label %if.end6.split.split.split.split, !dbg !418

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  %35 = phi i8* [ null, %if.end6.split.split ], [ %34, %if.end6.split.split.split ], !dbg !418
  %inc7 = add nsw i32 %31, 1, !dbg !418
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %35, i1 true), !dbg !418
  call void @__schedule__(i32 105, i32 1165, i32 5, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !418
  store i32 %inc7, i32* @cnt4, align 4, !dbg !418
  call void @__schedule__(i32 -1, i32 1168, i32 5, i32 3, i8* null, i32 -1), !dbg !419
  ret void, !dbg !419
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer3() #0 !dbg !420 {
entry:
  call void @_sym_notify_basic_block(i64 117462032), !dbg !421
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !421
  call void @__schedule__(i32 106, i32 1172, i32 6, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !421
  store i32 0, i32* @count, align 4, !dbg !421
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !422
  call void @__schedule__(i32 107, i32 1173, i32 6, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !422
  store i32 0, i32* @expect_close, align 4, !dbg !422
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !423
  call void @__schedule__(i32 108, i32 1175, i32 6, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !423
  %1 = load i32, i32* @count, align 4, !dbg !423
  %2 = icmp eq i8* null, %0, !dbg !423
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !423

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !423
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !423
  br label %entry.split.split, !dbg !423

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !423
  %tobool = icmp ne i32 %1, 0, !dbg !423
  %6 = icmp eq i8* null, %5, !dbg !425
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !425

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 117465024, i32 25, i32 6, i32 1175), !dbg !425
  br label %entry.split.split.split.split, !dbg !425

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !425

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117463184), !dbg !426
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !426
  call void @__schedule__(i32 109, i32 1176, i32 6, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !426
  %8 = load i32, i32* @nowayout, align 4, !dbg !426
  %9 = icmp eq i8* null, %7, !dbg !426
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !426

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !426
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !426
  br label %if.then.split.split, !dbg !426

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !426
  %tobool1 = icmp ne i32 %8, 0, !dbg !426
  %13 = icmp eq i8* null, %12, !dbg !429
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !429

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 117465552, i32 26, i32 6, i32 1176), !dbg !429
  br label %if.then.split.split.split.split, !dbg !429

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !429

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117463264), !dbg !430
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !430
  call void @__schedule__(i32 110, i32 1181, i32 6, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !430
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !430
  %16 = icmp eq i8* null, %14, !dbg !430
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !430

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !430
  br label %if.then2.split.split, !dbg !430

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !430
  %conv = sext i8 %15 to i32, !dbg !430
  %19 = icmp eq i8* null, %18, !dbg !433
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !433

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !433
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !433
  br label %if.then2.split.split.split.split, !dbg !433

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !433
  %cmp = icmp ne i32 %conv, 86, !dbg !433
  %23 = icmp eq i8* null, %22, !dbg !434
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !434

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 117466240, i32 27, i32 6, i32 1181), !dbg !434
  br label %if.then2.split.split.split.split.split.split, !dbg !434

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !434

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117463344), !dbg !435
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !435
  call void @__schedule__(i32 111, i32 1182, i32 6, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !435
  store i32 0, i32* @expect_close, align 4, !dbg !435
  br label %if.end, !dbg !437

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117463424), !dbg !438
  br label %if.end5, !dbg !438

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117463504), !dbg !439
  br label %if.end6, !dbg !439

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117463584), !dbg !440
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt6 to i64), i64 4, i1 true), !dbg !440
  call void @__schedule__(i32 112, i32 1186, i32 6, i32 0, i8* bitcast (i32* @cnt6 to i8*), i32 4), !dbg !440
  %25 = load i32, i32* @cnt6, align 4, !dbg !440
  %26 = icmp eq i8* null, %24, !dbg !440
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !440

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !440
  %28 = call i8* @_sym_build_add(i8* %24, i8* %27), !dbg !440
  br label %if.end6.split.split, !dbg !440

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !440
  %inc = add nsw i32 %25, 1, !dbg !440
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt6 to i64), i64 4, i8* %29, i1 true), !dbg !440
  call void @__schedule__(i32 113, i32 1186, i32 6, i32 1, i8* bitcast (i32* @cnt6 to i8*), i32 4), !dbg !440
  store i32 %inc, i32* @cnt6, align 4, !dbg !440
  call void @__schedule__(i32 -1, i32 1189, i32 6, i32 3, i8* null, i32 -1), !dbg !441
  ret void, !dbg !441
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer4() #0 !dbg !442 {
entry:
  call void @_sym_notify_basic_block(i64 117467536), !dbg !443
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i8* null, i1 true), !dbg !443
  call void @__schedule__(i32 114, i32 1193, i32 7, i32 1, i8* bitcast (i32* @test_global_var3 to i8*), i32 4), !dbg !443
  store i32 10, i32* @test_global_var3, align 4, !dbg !443
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !444
  call void @__schedule__(i32 115, i32 1194, i32 7, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !444
  store i32 0, i32* @count, align 4, !dbg !444
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !445
  call void @__schedule__(i32 116, i32 1195, i32 7, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !445
  store i32 0, i32* @expect_close, align 4, !dbg !445
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !446
  call void @__schedule__(i32 117, i32 1197, i32 7, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !446
  %1 = load i32, i32* @count, align 4, !dbg !446
  %2 = icmp eq i8* null, %0, !dbg !446
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !446

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !446
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !446
  br label %entry.split.split, !dbg !446

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !446
  %tobool = icmp ne i32 %1, 0, !dbg !446
  %6 = icmp eq i8* null, %5, !dbg !448
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !448

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 117472416, i32 28, i32 7, i32 1197), !dbg !448
  br label %entry.split.split.split.split, !dbg !448

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !448

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117468272), !dbg !449
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !449
  call void @__schedule__(i32 118, i32 1198, i32 7, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !449
  %8 = load i32, i32* @nowayout, align 4, !dbg !449
  %9 = icmp eq i8* null, %7, !dbg !449
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !449

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !449
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !449
  br label %if.then.split.split, !dbg !449

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !449
  %tobool1 = icmp ne i32 %8, 0, !dbg !449
  %13 = icmp eq i8* null, %12, !dbg !452
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !452

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 117472944, i32 29, i32 7, i32 1198), !dbg !452
  br label %if.then.split.split.split.split, !dbg !452

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !452

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117468352), !dbg !453
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !453
  call void @__schedule__(i32 119, i32 1203, i32 7, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !453
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !453
  %16 = icmp eq i8* null, %14, !dbg !453
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !453

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !453
  br label %if.then2.split.split, !dbg !453

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !453
  %conv = sext i8 %15 to i32, !dbg !453
  %19 = icmp eq i8* null, %18, !dbg !456
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !456

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !456
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !456
  br label %if.then2.split.split.split.split, !dbg !456

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !456
  %cmp = icmp ne i32 %conv, 86, !dbg !456
  %23 = icmp eq i8* null, %22, !dbg !457
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !457

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 117473632, i32 30, i32 7, i32 1203), !dbg !457
  br label %if.then2.split.split.split.split.split.split, !dbg !457

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !457

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117468432), !dbg !458
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !458
  call void @__schedule__(i32 120, i32 1204, i32 7, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !458
  store i32 0, i32* @expect_close, align 4, !dbg !458
  br label %if.end, !dbg !460

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 117468512), !dbg !461
  br label %if.end5, !dbg !461

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 117468592), !dbg !462
  br label %if.end6, !dbg !462

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 117468672), !dbg !463
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt7 to i64), i64 4, i1 true), !dbg !463
  call void @__schedule__(i32 121, i32 1208, i32 7, i32 0, i8* bitcast (i32* @cnt7 to i8*), i32 4), !dbg !463
  %25 = load i32, i32* @cnt7, align 4, !dbg !463
  %26 = icmp eq i8* null, %24, !dbg !463
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !463

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !463
  %28 = call i8* @_sym_build_add(i8* %24, i8* %27), !dbg !463
  br label %if.end6.split.split, !dbg !463

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !463
  %inc = add nsw i32 %25, 1, !dbg !463
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt7 to i64), i64 4, i8* %29, i1 true), !dbg !463
  call void @__schedule__(i32 122, i32 1208, i32 7, i32 1, i8* bitcast (i32* @cnt7 to i8*), i32 4), !dbg !463
  store i32 %inc, i32* @cnt7, align 4, !dbg !463
  call void @__schedule__(i32 -1, i32 1211, i32 7, i32 3, i8* null, i32 -1), !dbg !464
  ret void, !dbg !464
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer5(i8* %unused) #0 !dbg !465 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !469, metadata !DIExpression()), !dbg !470
  call void @wdtpci_write(i32 0), !dbg !471
  ret i8* null, !dbg !472
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer6(i8* %unused) #0 !dbg !473 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !474, metadata !DIExpression()), !dbg !475
  call void @wdtpci_write(i32 0), !dbg !476
  ret i8* null, !dbg !477
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer7(i8* %unused) #0 !dbg !478 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !479, metadata !DIExpression()), !dbg !480
  call void @wdtpci_write(i32 0), !dbg !481
  ret i8* null, !dbg !482
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer8(i8* %unused) #0 !dbg !483 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !484, metadata !DIExpression()), !dbg !485
  call void @wdtpci_write(i32 0), !dbg !486
  ret i8* null, !dbg !487
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer9(i8* %unused) #0 !dbg !488 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !489, metadata !DIExpression()), !dbg !490
  call void @wdtpci_write(i32 0), !dbg !491
  ret i8* null, !dbg !492
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer10(i8* %unused) #0 !dbg !493 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !494, metadata !DIExpression()), !dbg !495
  call void @wdtpci_write(i32 0), !dbg !496
  ret i8* null, !dbg !497
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer11(i8* %unused) #0 !dbg !498 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !499, metadata !DIExpression()), !dbg !500
  call void @wdtpci_write(i32 0), !dbg !501
  ret i8* null, !dbg !502
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer12(i8* %unused) #0 !dbg !503 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !504, metadata !DIExpression()), !dbg !505
  call void @wdtpci_write(i32 0), !dbg !506
  ret i8* null, !dbg !507
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer13(i8* %unused) #0 !dbg !508 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !509, metadata !DIExpression()), !dbg !510
  call void @wdtpci_write(i32 0), !dbg !511
  ret i8* null, !dbg !512
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer14(i8* %unused) #0 !dbg !513 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !514, metadata !DIExpression()), !dbg !515
  call void @wdtpci_write(i32 0), !dbg !516
  ret i8* null, !dbg !517
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer15(i8* %unused) #0 !dbg !518 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !519, metadata !DIExpression()), !dbg !520
  call void @wdtpci_write(i32 0), !dbg !521
  ret i8* null, !dbg !522
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer16(i8* %unused) #0 !dbg !523 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !524, metadata !DIExpression()), !dbg !525
  call void @wdtpci_write(i32 0), !dbg !526
  ret i8* null, !dbg !527
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer17(i8* %unused) #0 !dbg !528 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !529, metadata !DIExpression()), !dbg !530
  call void @wdtpci_write(i32 0), !dbg !531
  ret i8* null, !dbg !532
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer18(i8* %unused) #0 !dbg !533 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !534, metadata !DIExpression()), !dbg !535
  call void @wdtpci_write(i32 0), !dbg !536
  ret i8* null, !dbg !537
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer19(i8* %unused) #0 !dbg !538 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !539, metadata !DIExpression()), !dbg !540
  call void @wdtpci_write(i32 0), !dbg !541
  ret i8* null, !dbg !542
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer20(i8* %unused) #0 !dbg !543 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !544, metadata !DIExpression()), !dbg !545
  call void @wdtpci_write(i32 0), !dbg !546
  ret i8* null, !dbg !547
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer21(i8* %unused) #0 !dbg !548 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !549, metadata !DIExpression()), !dbg !550
  call void @wdtpci_write(i32 0), !dbg !551
  ret i8* null, !dbg !552
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer22(i8* %unused) #0 !dbg !553 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !554, metadata !DIExpression()), !dbg !555
  call void @wdtpci_write(i32 0), !dbg !556
  ret i8* null, !dbg !557
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer23(i8* %unused) #0 !dbg !558 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !559, metadata !DIExpression()), !dbg !560
  call void @wdtpci_write(i32 0), !dbg !561
  ret i8* null, !dbg !562
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer24(i8* %unused) #0 !dbg !563 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !564, metadata !DIExpression()), !dbg !565
  call void @wdtpci_write(i32 0), !dbg !566
  ret i8* null, !dbg !567
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer25(i8* %unused) #0 !dbg !568 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !569, metadata !DIExpression()), !dbg !570
  call void @wdtpci_write(i32 0), !dbg !571
  ret i8* null, !dbg !572
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer26(i8* %unused) #0 !dbg !573 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !574, metadata !DIExpression()), !dbg !575
  call void @wdtpci_write(i32 0), !dbg !576
  ret i8* null, !dbg !577
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer27(i8* %unused) #0 !dbg !578 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !579, metadata !DIExpression()), !dbg !580
  call void @wdtpci_write(i32 0), !dbg !581
  ret i8* null, !dbg !582
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer28(i8* %unused) #0 !dbg !583 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !584, metadata !DIExpression()), !dbg !585
  call void @wdtpci_write(i32 0), !dbg !586
  ret i8* null, !dbg !587
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer29(i8* %unused) #0 !dbg !588 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !589, metadata !DIExpression()), !dbg !590
  call void @wdtpci_write(i32 0), !dbg !591
  ret i8* null, !dbg !592
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !593 {
entry:
  call void @_sym_notify_basic_block(i64 117520288), !dbg !594
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !594
  store i32 0, i32* @count, align 4, !dbg !594
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !595
  store i32 0, i32* @expect_close, align 4, !dbg !595
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i8* null, i1 true), !dbg !596
  store i32 1, i32* @test_global_condition1, align 4, !dbg !596
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i8* null, i1 true), !dbg !597
  store i32 1, i32* @test_global_condition2, align 4, !dbg !597
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i8* null, i1 true), !dbg !598
  store i32 1, i32* @test_global_condition3, align 4, !dbg !598
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i8* null, i1 true), !dbg !599
  store i32 1, i32* @test_global_condition4, align 4, !dbg !599
  ret void, !dbg !600
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !601 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 0, i32* @count, align 4, !dbg !604
  store i32 0, i32* @expect_close, align 4, !dbg !605
  store i32 1, i32* @test_global_condition1, align 4, !dbg !606
  store i32 1, i32* @test_global_condition2, align 4, !dbg !607
  store i32 1, i32* @test_global_condition3, align 4, !dbg !608
  store i32 1, i32* @test_global_condition4, align 4, !dbg !609
  ret i32 0, !dbg !610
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
  store i32 60, i32* @heartbeat, align 4
  store i32 0, i32* @nowayout, align 4
  store i32 0, i32* @wdtpci_lock, align 4
  store i8 0, i8* @wdt_dc_port, align 1
  store i32 0, i32* @wd_heartbeat, align 4
  store i32 0, i32* @expect_close, align 4
  store i8 0, i8* @wdtpci_write_buf, align 1
  store i32 0, i32* @open_sem, align 4
  store i32 0, i32* @test_global_var1, align 4
  store i32 0, i32* @count, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @test_global_condition1, align 4
  store i32 0, i32* @test_global_var2, align 4
  store i32 0, i32* @cnt5, align 4
  store i32 0, i32* @test_global_condition3, align 4
  store i32 0, i32* @test_global_condition4, align 4
  store i32 0, i32* @cnt8, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @test_global_var3, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @cnt6, align 4
  store i32 0, i32* @cnt7, align 4
  store i32 0, i32* @test_global_condition2, align 4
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
attributes #2 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!72, !73, !74}
!llvm.ident = !{!75}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "heartbeat", scope: !2, file: !3, line: 226, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !7, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "wdt_pci_3.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AV_NI/wdt_pci_3")
!4 = !{}
!5 = !{!6}
!6 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!7 = !{!0, !8, !11, !13, !15, !18, !20, !23, !25, !27, !29, !31, !33, !35, !37, !39, !41, !43, !45, !47, !49, !51, !53, !58, !60, !62, !64, !66, !68, !70}
!8 = !DIGlobalVariableExpression(var: !9, expr: !DIExpression())
!9 = distinct !DIGlobalVariable(name: "nowayout", scope: !2, file: !3, line: 232, type: !10, isLocal: false, isDefinition: true)
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "wdtpci_write_buf", scope: !2, file: !3, line: 124, type: !6, isLocal: false, isDefinition: true)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(name: "wdt_dc_port", scope: !2, file: !3, line: 127, type: !6, isLocal: false, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "jiffies", scope: !2, file: !3, line: 130, type: !17, isLocal: false, isDefinition: true)
!17 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(name: "dev_count", scope: !2, file: !3, line: 212, type: !10, isLocal: false, isDefinition: true)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(name: "open_sem", scope: !2, file: !3, line: 215, type: !22, isLocal: false, isDefinition: true)
!22 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "wdtpci_lock", scope: !2, file: !3, line: 217, type: !10, isLocal: false, isDefinition: true)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "expect_close", scope: !2, file: !3, line: 218, type: !10, isLocal: false, isDefinition: true)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(name: "io", scope: !2, file: !3, line: 220, type: !10, isLocal: false, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(name: "irq", scope: !2, file: !3, line: 221, type: !10, isLocal: false, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "wd_heartbeat", scope: !2, file: !3, line: 227, type: !10, isLocal: false, isDefinition: true)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 971, type: !10, isLocal: false, isDefinition: true)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 971, type: !10, isLocal: false, isDefinition: true)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 971, type: !10, isLocal: false, isDefinition: true)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "cnt4", scope: !2, file: !3, line: 971, type: !10, isLocal: false, isDefinition: true)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(name: "cnt5", scope: !2, file: !3, line: 971, type: !10, isLocal: false, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(name: "cnt6", scope: !2, file: !3, line: 971, type: !10, isLocal: false, isDefinition: true)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "cnt7", scope: !2, file: !3, line: 971, type: !10, isLocal: false, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "cnt8", scope: !2, file: !3, line: 971, type: !10, isLocal: false, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "count", scope: !2, file: !3, line: 972, type: !10, isLocal: false, isDefinition: true)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "buf", scope: !2, file: !3, line: 973, type: !10, isLocal: false, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(name: "test_global_array", scope: !2, file: !3, line: 974, type: !55, isLocal: false, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 320000, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 10000)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(name: "test_global_var1", scope: !2, file: !3, line: 975, type: !10, isLocal: false, isDefinition: true)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(name: "test_global_var2", scope: !2, file: !3, line: 976, type: !10, isLocal: false, isDefinition: true)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "test_global_var3", scope: !2, file: !3, line: 977, type: !10, isLocal: false, isDefinition: true)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(name: "test_global_condition1", scope: !2, file: !3, line: 978, type: !10, isLocal: false, isDefinition: true)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "test_global_condition2", scope: !2, file: !3, line: 979, type: !10, isLocal: false, isDefinition: true)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "test_global_condition3", scope: !2, file: !3, line: 980, type: !10, isLocal: false, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(name: "test_global_condition4", scope: !2, file: !3, line: 981, type: !10, isLocal: false, isDefinition: true)
!72 = !{i32 7, !"Dwarf Version", i32 4}
!73 = !{i32 2, !"Debug Info Version", i32 3}
!74 = !{i32 1, !"wchar_size", i32 4}
!75 = !{!"clang version 12.0.1"}
!76 = distinct !DISubprogram(name: "spin_lock", scope: !3, file: !3, line: 146, type: !77, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!77 = !DISubroutineType(types: !78)
!78 = !{null, !10}
!79 = !DILocalVariable(name: "l", arg: 1, scope: !76, file: !3, line: 146, type: !10)
!80 = !DILocation(line: 146, column: 20, scope: !76)
!81 = !DILocation(line: 147, column: 3, scope: !76)
!82 = !DILocation(line: 148, column: 5, scope: !83)
!83 = distinct !DILexicalBlock(scope: !76, file: !3, line: 147, column: 6)
!84 = !DILocation(line: 148, column: 12, scope: !83)
!85 = distinct !{!85, !82, !86, !87}
!86 = !DILocation(line: 150, column: 5, scope: !83)
!87 = !{!"llvm.loop.mustprogress"}
!88 = !DILocation(line: 151, column: 3, scope: !83)
!89 = !DILocation(line: 152, column: 1, scope: !76)
!90 = distinct !DISubprogram(name: "spin_unlock", scope: !3, file: !3, line: 153, type: !77, scopeLine: 153, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!91 = !DILocalVariable(name: "l", arg: 1, scope: !90, file: !3, line: 153, type: !10)
!92 = !DILocation(line: 153, column: 22, scope: !90)
!93 = !DILocation(line: 154, column: 3, scope: !90)
!94 = !DILocation(line: 155, column: 7, scope: !95)
!95 = distinct !DILexicalBlock(scope: !90, file: !3, line: 154, column: 6)
!96 = !DILocation(line: 156, column: 3, scope: !95)
!97 = !DILocation(line: 157, column: 1, scope: !90)
!98 = distinct !DISubprogram(name: "outb", scope: !3, file: !3, line: 159, type: !99, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!99 = !DISubroutineType(types: !100)
!100 = !{null, !10, !10}
!101 = !DILocalVariable(name: "v", arg: 1, scope: !98, file: !3, line: 159, type: !10)
!102 = !DILocation(line: 159, column: 15, scope: !98)
!103 = !DILocalVariable(name: "l", arg: 2, scope: !98, file: !3, line: 159, type: !10)
!104 = !DILocation(line: 159, column: 22, scope: !98)
!105 = !DILocation(line: 160, column: 3, scope: !98)
!106 = !DILocation(line: 161, column: 9, scope: !107)
!107 = distinct !DILexicalBlock(scope: !98, file: !3, line: 160, column: 6)
!108 = !DILocation(line: 161, column: 7, scope: !107)
!109 = !DILocation(line: 162, column: 3, scope: !107)
!110 = !DILocation(line: 163, column: 1, scope: !98)
!111 = distinct !DISubprogram(name: "udelay", scope: !3, file: !3, line: 169, type: !77, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!112 = !DILocalVariable(name: "t", arg: 1, scope: !111, file: !3, line: 169, type: !10)
!113 = !DILocation(line: 169, column: 17, scope: !111)
!114 = !DILocation(line: 170, column: 3, scope: !111)
!115 = !DILocation(line: 171, column: 3, scope: !116)
!116 = distinct !DILexicalBlock(scope: !111, file: !3, line: 170, column: 6)
!117 = !DILocation(line: 172, column: 1, scope: !111)
!118 = distinct !DISubprogram(name: "clear_bit", scope: !3, file: !3, line: 176, type: !99, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!119 = !DILocalVariable(name: "unused", arg: 1, scope: !118, file: !3, line: 176, type: !10)
!120 = !DILocation(line: 176, column: 20, scope: !118)
!121 = !DILocalVariable(name: "v", arg: 2, scope: !118, file: !3, line: 176, type: !10)
!122 = !DILocation(line: 176, column: 32, scope: !118)
!123 = !DILocation(line: 177, column: 3, scope: !118)
!124 = !DILocation(line: 178, column: 7, scope: !125)
!125 = distinct !DILexicalBlock(scope: !118, file: !3, line: 177, column: 6)
!126 = !DILocation(line: 179, column: 3, scope: !125)
!127 = !DILocation(line: 180, column: 1, scope: !118)
!128 = distinct !DISubprogram(name: "up", scope: !3, file: !3, line: 184, type: !77, scopeLine: 184, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!129 = !DILocalVariable(name: "a", arg: 1, scope: !128, file: !3, line: 184, type: !10)
!130 = !DILocation(line: 184, column: 13, scope: !128)
!131 = !DILocation(line: 185, column: 3, scope: !128)
!132 = !DILocation(line: 186, column: 5, scope: !133)
!133 = distinct !DILexicalBlock(scope: !128, file: !3, line: 185, column: 6)
!134 = !DILocation(line: 187, column: 2, scope: !133)
!135 = !DILocation(line: 188, column: 1, scope: !128)
!136 = distinct !DISubprogram(name: "wdt_ctr_mode", scope: !3, file: !3, line: 257, type: !99, scopeLine: 257, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!137 = !DILocalVariable(name: "ctr", arg: 1, scope: !136, file: !3, line: 257, type: !10)
!138 = !DILocation(line: 257, column: 23, scope: !136)
!139 = !DILocalVariable(name: "mode", arg: 2, scope: !136, file: !3, line: 257, type: !10)
!140 = !DILocation(line: 257, column: 32, scope: !136)
!141 = !DILocation(line: 258, column: 3, scope: !136)
!142 = !DILocation(line: 259, column: 5, scope: !143)
!143 = distinct !DILexicalBlock(scope: !136, file: !3, line: 258, column: 6)
!144 = !DILocation(line: 259, column: 9, scope: !143)
!145 = !DILocation(line: 259, column: 13, scope: !143)
!146 = !DILocation(line: 259, column: 17, scope: !143)
!147 = !DILocation(line: 259, column: 21, scope: !143)
!148 = !DILocation(line: 259, column: 25, scope: !143)
!149 = !DILocation(line: 259, column: 29, scope: !143)
!150 = !DILocation(line: 260, column: 5, scope: !143)
!151 = !DILocation(line: 261, column: 3, scope: !143)
!152 = !DILocation(line: 262, column: 1, scope: !136)
!153 = distinct !DISubprogram(name: "wdt_ctr_load", scope: !3, file: !3, line: 270, type: !99, scopeLine: 270, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!154 = !DILocalVariable(name: "ctr", arg: 1, scope: !153, file: !3, line: 270, type: !10)
!155 = !DILocation(line: 270, column: 23, scope: !153)
!156 = !DILocalVariable(name: "val", arg: 2, scope: !153, file: !3, line: 270, type: !10)
!157 = !DILocation(line: 270, column: 32, scope: !153)
!158 = !DILocation(line: 271, column: 3, scope: !153)
!159 = !DILocation(line: 273, column: 3, scope: !160)
!160 = distinct !DILexicalBlock(scope: !153, file: !3, line: 271, column: 6)
!161 = !DILocation(line: 274, column: 1, scope: !153)
!162 = distinct !DISubprogram(name: "wdtpci_stop", scope: !3, file: !3, line: 332, type: !163, scopeLine: 332, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!163 = !DISubroutineType(types: !164)
!164 = !{null}
!165 = !DILocation(line: 333, column: 3, scope: !162)
!166 = !DILocation(line: 334, column: 14, scope: !167)
!167 = distinct !DILexicalBlock(scope: !162, file: !3, line: 333, column: 6)
!168 = !DILocation(line: 334, column: 4, scope: !167)
!169 = !DILocation(line: 336, column: 11, scope: !167)
!170 = !DILocation(line: 337, column: 5, scope: !167)
!171 = !DILocation(line: 338, column: 16, scope: !167)
!172 = !DILocation(line: 338, column: 4, scope: !167)
!173 = !DILocation(line: 339, column: 3, scope: !167)
!174 = !DILocation(line: 340, column: 1, scope: !162)
!175 = distinct !DISubprogram(name: "wdtpci_ping", scope: !3, file: !3, line: 362, type: !163, scopeLine: 362, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!176 = !DILocation(line: 363, column: 3, scope: !175)
!177 = !DILocation(line: 364, column: 14, scope: !178)
!178 = distinct !DILexicalBlock(scope: !175, file: !3, line: 363, column: 6)
!179 = !DILocation(line: 364, column: 4, scope: !178)
!180 = !DILocation(line: 365, column: 11, scope: !178)
!181 = !DILocation(line: 366, column: 5, scope: !178)
!182 = !DILocation(line: 367, column: 20, scope: !178)
!183 = !DILocation(line: 367, column: 5, scope: !178)
!184 = !DILocation(line: 368, column: 5, scope: !178)
!185 = !DILocation(line: 369, column: 16, scope: !178)
!186 = !DILocation(line: 369, column: 4, scope: !178)
!187 = !DILocation(line: 370, column: 3, scope: !178)
!188 = !DILocation(line: 371, column: 1, scope: !175)
!189 = distinct !DISubprogram(name: "wdtpci_write", scope: !3, file: !3, line: 530, type: !77, scopeLine: 530, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!190 = !DILocalVariable(name: "count", arg: 1, scope: !189, file: !3, line: 530, type: !10)
!191 = !DILocation(line: 530, column: 23, scope: !189)
!192 = !DILocation(line: 531, column: 3, scope: !189)
!193 = !DILocation(line: 532, column: 9, scope: !194)
!194 = distinct !DILexicalBlock(scope: !195, file: !3, line: 532, column: 9)
!195 = distinct !DILexicalBlock(scope: !189, file: !3, line: 531, column: 6)
!196 = !DILocation(line: 532, column: 9, scope: !195)
!197 = !DILocation(line: 533, column: 12, scope: !198)
!198 = distinct !DILexicalBlock(scope: !199, file: !3, line: 533, column: 11)
!199 = distinct !DILexicalBlock(scope: !194, file: !3, line: 532, column: 16)
!200 = !DILocation(line: 533, column: 11, scope: !199)
!201 = !DILocation(line: 536, column: 22, scope: !202)
!202 = distinct !DILexicalBlock(scope: !198, file: !3, line: 533, column: 22)
!203 = !DILocation(line: 538, column: 13, scope: !204)
!204 = distinct !DILexicalBlock(scope: !202, file: !3, line: 538, column: 13)
!205 = !DILocation(line: 538, column: 30, scope: !204)
!206 = !DILocation(line: 538, column: 13, scope: !202)
!207 = !DILocation(line: 539, column: 24, scope: !208)
!208 = distinct !DILexicalBlock(scope: !204, file: !3, line: 538, column: 38)
!209 = !DILocation(line: 540, column: 9, scope: !208)
!210 = !DILocation(line: 541, column: 7, scope: !202)
!211 = !DILocation(line: 542, column: 5, scope: !199)
!212 = !DILocation(line: 543, column: 3, scope: !195)
!213 = !DILocation(line: 544, column: 1, scope: !189)
!214 = distinct !DISubprogram(name: "wdtpci_release", scope: !3, file: !3, line: 665, type: !163, scopeLine: 665, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!215 = !DILocation(line: 666, column: 3, scope: !214)
!216 = !DILocation(line: 667, column: 9, scope: !217)
!217 = distinct !DILexicalBlock(scope: !218, file: !3, line: 667, column: 9)
!218 = distinct !DILexicalBlock(scope: !214, file: !3, line: 666, column: 6)
!219 = !DILocation(line: 667, column: 22, scope: !217)
!220 = !DILocation(line: 667, column: 9, scope: !218)
!221 = !DILocation(line: 669, column: 5, scope: !222)
!222 = distinct !DILexicalBlock(scope: !217, file: !3, line: 667, column: 29)
!223 = !DILocation(line: 671, column: 7, scope: !224)
!224 = distinct !DILexicalBlock(scope: !217, file: !3, line: 669, column: 12)
!225 = !DILocation(line: 673, column: 18, scope: !218)
!226 = !DILocation(line: 674, column: 8, scope: !218)
!227 = !DILocation(line: 674, column: 5, scope: !218)
!228 = !DILocation(line: 675, column: 3, scope: !218)
!229 = !DILocation(line: 676, column: 1, scope: !214)
!230 = distinct !DISubprogram(name: "closer1", scope: !3, file: !3, line: 984, type: !163, scopeLine: 984, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!231 = !DILocation(line: 987, column: 21, scope: !230)
!232 = !DILocation(line: 988, column: 26, scope: !230)
!233 = !DILocation(line: 989, column: 22, scope: !230)
!234 = !DILocation(line: 990, column: 15, scope: !230)
!235 = !DILocation(line: 992, column: 13, scope: !236)
!236 = distinct !DILexicalBlock(scope: !230, file: !3, line: 992, column: 13)
!237 = !DILocation(line: 992, column: 13, scope: !230)
!238 = !DILocation(line: 993, column: 18, scope: !239)
!239 = distinct !DILexicalBlock(scope: !240, file: !3, line: 993, column: 17)
!240 = distinct !DILexicalBlock(scope: !236, file: !3, line: 992, column: 20)
!241 = !DILocation(line: 993, column: 17, scope: !240)
!242 = !DILocation(line: 998, column: 21, scope: !243)
!243 = distinct !DILexicalBlock(scope: !244, file: !3, line: 998, column: 21)
!244 = distinct !DILexicalBlock(scope: !239, file: !3, line: 993, column: 28)
!245 = !DILocation(line: 998, column: 38, scope: !243)
!246 = !DILocation(line: 998, column: 21, scope: !244)
!247 = !DILocation(line: 999, column: 34, scope: !248)
!248 = distinct !DILexicalBlock(scope: !243, file: !3, line: 998, column: 46)
!249 = !DILocation(line: 1000, column: 17, scope: !248)
!250 = !DILocation(line: 1001, column: 13, scope: !244)
!251 = !DILocation(line: 1002, column: 9, scope: !240)
!252 = !DILocation(line: 1005, column: 13, scope: !253)
!253 = distinct !DILexicalBlock(scope: !230, file: !3, line: 1005, column: 13)
!254 = !DILocation(line: 1005, column: 26, scope: !253)
!255 = !DILocation(line: 1005, column: 13, scope: !230)
!256 = !DILocation(line: 1007, column: 9, scope: !257)
!257 = distinct !DILexicalBlock(scope: !253, file: !3, line: 1005, column: 33)
!258 = !DILocation(line: 1011, column: 22, scope: !230)
!259 = !DILocation(line: 1013, column: 13, scope: !230)
!260 = !DILocation(line: 1016, column: 1, scope: !230)
!261 = distinct !DISubprogram(name: "closer2", scope: !3, file: !3, line: 1018, type: !163, scopeLine: 1018, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!262 = !DILocation(line: 1021, column: 26, scope: !261)
!263 = !DILocation(line: 1022, column: 22, scope: !261)
!264 = !DILocation(line: 1023, column: 15, scope: !261)
!265 = !DILocation(line: 1025, column: 13, scope: !266)
!266 = distinct !DILexicalBlock(scope: !261, file: !3, line: 1025, column: 13)
!267 = !DILocation(line: 1025, column: 13, scope: !261)
!268 = !DILocation(line: 1026, column: 18, scope: !269)
!269 = distinct !DILexicalBlock(scope: !270, file: !3, line: 1026, column: 17)
!270 = distinct !DILexicalBlock(scope: !266, file: !3, line: 1025, column: 20)
!271 = !DILocation(line: 1026, column: 17, scope: !270)
!272 = !DILocation(line: 1031, column: 21, scope: !273)
!273 = distinct !DILexicalBlock(scope: !274, file: !3, line: 1031, column: 21)
!274 = distinct !DILexicalBlock(scope: !269, file: !3, line: 1026, column: 28)
!275 = !DILocation(line: 1031, column: 38, scope: !273)
!276 = !DILocation(line: 1031, column: 21, scope: !274)
!277 = !DILocation(line: 1032, column: 34, scope: !278)
!278 = distinct !DILexicalBlock(scope: !273, file: !3, line: 1031, column: 46)
!279 = !DILocation(line: 1033, column: 17, scope: !278)
!280 = !DILocation(line: 1034, column: 13, scope: !274)
!281 = !DILocation(line: 1035, column: 9, scope: !270)
!282 = !DILocation(line: 1038, column: 13, scope: !283)
!283 = distinct !DILexicalBlock(scope: !261, file: !3, line: 1038, column: 13)
!284 = !DILocation(line: 1038, column: 26, scope: !283)
!285 = !DILocation(line: 1038, column: 13, scope: !261)
!286 = !DILocation(line: 1040, column: 9, scope: !287)
!287 = distinct !DILexicalBlock(scope: !283, file: !3, line: 1038, column: 33)
!288 = !DILocation(line: 1044, column: 22, scope: !261)
!289 = !DILocation(line: 1046, column: 13, scope: !261)
!290 = !DILocation(line: 1048, column: 7, scope: !291)
!291 = distinct !DILexicalBlock(scope: !261, file: !3, line: 1048, column: 7)
!292 = !DILocation(line: 1048, column: 30, scope: !291)
!293 = !DILocation(line: 1048, column: 7, scope: !261)
!294 = !DILocation(line: 1048, column: 45, scope: !291)
!295 = !DILocation(line: 1048, column: 43, scope: !291)
!296 = !DILocation(line: 1048, column: 36, scope: !291)
!297 = !DILocation(line: 1051, column: 1, scope: !261)
!298 = distinct !DISubprogram(name: "closer3", scope: !3, file: !3, line: 1054, type: !163, scopeLine: 1054, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!299 = !DILocation(line: 1057, column: 26, scope: !298)
!300 = !DILocation(line: 1058, column: 22, scope: !298)
!301 = !DILocation(line: 1059, column: 15, scope: !298)
!302 = !DILocation(line: 1061, column: 13, scope: !303)
!303 = distinct !DILexicalBlock(scope: !298, file: !3, line: 1061, column: 13)
!304 = !DILocation(line: 1061, column: 13, scope: !298)
!305 = !DILocation(line: 1062, column: 18, scope: !306)
!306 = distinct !DILexicalBlock(scope: !307, file: !3, line: 1062, column: 17)
!307 = distinct !DILexicalBlock(scope: !303, file: !3, line: 1061, column: 20)
!308 = !DILocation(line: 1062, column: 17, scope: !307)
!309 = !DILocation(line: 1067, column: 21, scope: !310)
!310 = distinct !DILexicalBlock(scope: !311, file: !3, line: 1067, column: 21)
!311 = distinct !DILexicalBlock(scope: !306, file: !3, line: 1062, column: 28)
!312 = !DILocation(line: 1067, column: 38, scope: !310)
!313 = !DILocation(line: 1067, column: 21, scope: !311)
!314 = !DILocation(line: 1068, column: 34, scope: !315)
!315 = distinct !DILexicalBlock(scope: !310, file: !3, line: 1067, column: 46)
!316 = !DILocation(line: 1069, column: 17, scope: !315)
!317 = !DILocation(line: 1070, column: 13, scope: !311)
!318 = !DILocation(line: 1071, column: 9, scope: !307)
!319 = !DILocation(line: 1074, column: 13, scope: !320)
!320 = distinct !DILexicalBlock(scope: !298, file: !3, line: 1074, column: 13)
!321 = !DILocation(line: 1074, column: 26, scope: !320)
!322 = !DILocation(line: 1074, column: 13, scope: !298)
!323 = !DILocation(line: 1076, column: 9, scope: !324)
!324 = distinct !DILexicalBlock(scope: !320, file: !3, line: 1074, column: 33)
!325 = !DILocation(line: 1080, column: 22, scope: !298)
!326 = !DILocation(line: 1082, column: 13, scope: !298)
!327 = !DILocation(line: 1085, column: 1, scope: !298)
!328 = distinct !DISubprogram(name: "closer4", scope: !3, file: !3, line: 1087, type: !163, scopeLine: 1087, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!329 = !DILocation(line: 1089, column: 26, scope: !328)
!330 = !DILocation(line: 1090, column: 22, scope: !328)
!331 = !DILocation(line: 1091, column: 15, scope: !328)
!332 = !DILocation(line: 1093, column: 13, scope: !333)
!333 = distinct !DILexicalBlock(scope: !328, file: !3, line: 1093, column: 13)
!334 = !DILocation(line: 1093, column: 13, scope: !328)
!335 = !DILocation(line: 1094, column: 18, scope: !336)
!336 = distinct !DILexicalBlock(scope: !337, file: !3, line: 1094, column: 17)
!337 = distinct !DILexicalBlock(scope: !333, file: !3, line: 1093, column: 20)
!338 = !DILocation(line: 1094, column: 17, scope: !337)
!339 = !DILocation(line: 1099, column: 21, scope: !340)
!340 = distinct !DILexicalBlock(scope: !341, file: !3, line: 1099, column: 21)
!341 = distinct !DILexicalBlock(scope: !336, file: !3, line: 1094, column: 28)
!342 = !DILocation(line: 1099, column: 38, scope: !340)
!343 = !DILocation(line: 1099, column: 21, scope: !341)
!344 = !DILocation(line: 1100, column: 34, scope: !345)
!345 = distinct !DILexicalBlock(scope: !340, file: !3, line: 1099, column: 46)
!346 = !DILocation(line: 1101, column: 17, scope: !345)
!347 = !DILocation(line: 1102, column: 13, scope: !341)
!348 = !DILocation(line: 1103, column: 9, scope: !337)
!349 = !DILocation(line: 1106, column: 13, scope: !350)
!350 = distinct !DILexicalBlock(scope: !328, file: !3, line: 1106, column: 13)
!351 = !DILocation(line: 1106, column: 26, scope: !350)
!352 = !DILocation(line: 1106, column: 13, scope: !328)
!353 = !DILocation(line: 1108, column: 9, scope: !354)
!354 = distinct !DILexicalBlock(scope: !350, file: !3, line: 1106, column: 33)
!355 = !DILocation(line: 1111, column: 7, scope: !356)
!356 = distinct !DILexicalBlock(scope: !328, file: !3, line: 1111, column: 7)
!357 = !DILocation(line: 1111, column: 30, scope: !356)
!358 = !DILocation(line: 1111, column: 7, scope: !328)
!359 = !DILocation(line: 1111, column: 53, scope: !356)
!360 = !DILocation(line: 1111, column: 36, scope: !356)
!361 = !DILocation(line: 1112, column: 12, scope: !362)
!362 = distinct !DILexicalBlock(scope: !328, file: !3, line: 1112, column: 12)
!363 = !DILocation(line: 1112, column: 35, scope: !362)
!364 = !DILocation(line: 1112, column: 12, scope: !328)
!365 = !DILocation(line: 1112, column: 58, scope: !362)
!366 = !DILocation(line: 1112, column: 41, scope: !362)
!367 = !DILocation(line: 1113, column: 22, scope: !328)
!368 = !DILocation(line: 1115, column: 13, scope: !328)
!369 = !DILocation(line: 1118, column: 1, scope: !328)
!370 = distinct !DISubprogram(name: "writer1", scope: !3, file: !3, line: 1120, type: !163, scopeLine: 1120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!371 = !DILocation(line: 1122, column: 15, scope: !370)
!372 = !DILocation(line: 1123, column: 22, scope: !370)
!373 = !DILocation(line: 1125, column: 13, scope: !374)
!374 = distinct !DILexicalBlock(scope: !370, file: !3, line: 1125, column: 13)
!375 = !DILocation(line: 1125, column: 13, scope: !370)
!376 = !DILocation(line: 1127, column: 18, scope: !377)
!377 = distinct !DILexicalBlock(scope: !378, file: !3, line: 1127, column: 17)
!378 = distinct !DILexicalBlock(scope: !374, file: !3, line: 1125, column: 20)
!379 = !DILocation(line: 1127, column: 17, scope: !378)
!380 = !DILocation(line: 1132, column: 21, scope: !381)
!381 = distinct !DILexicalBlock(scope: !382, file: !3, line: 1132, column: 21)
!382 = distinct !DILexicalBlock(scope: !377, file: !3, line: 1127, column: 28)
!383 = !DILocation(line: 1132, column: 38, scope: !381)
!384 = !DILocation(line: 1132, column: 21, scope: !382)
!385 = !DILocation(line: 1133, column: 34, scope: !386)
!386 = distinct !DILexicalBlock(scope: !381, file: !3, line: 1132, column: 46)
!387 = !DILocation(line: 1134, column: 17, scope: !386)
!388 = !DILocation(line: 1135, column: 13, scope: !382)
!389 = !DILocation(line: 1136, column: 9, scope: !378)
!390 = !DILocation(line: 1138, column: 13, scope: !370)
!391 = !DILocation(line: 1140, column: 24, scope: !370)
!392 = !DILocation(line: 1141, column: 17, scope: !370)
!393 = !DILocation(line: 1141, column: 15, scope: !370)
!394 = !DILocation(line: 1142, column: 17, scope: !370)
!395 = !DILocation(line: 1142, column: 15, scope: !370)
!396 = !DILocation(line: 1145, column: 1, scope: !370)
!397 = distinct !DISubprogram(name: "writer2", scope: !3, file: !3, line: 1147, type: !163, scopeLine: 1147, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!398 = !DILocation(line: 1150, column: 15, scope: !397)
!399 = !DILocation(line: 1151, column: 22, scope: !397)
!400 = !DILocation(line: 1153, column: 13, scope: !401)
!401 = distinct !DILexicalBlock(scope: !397, file: !3, line: 1153, column: 13)
!402 = !DILocation(line: 1153, column: 13, scope: !397)
!403 = !DILocation(line: 1154, column: 18, scope: !404)
!404 = distinct !DILexicalBlock(scope: !405, file: !3, line: 1154, column: 17)
!405 = distinct !DILexicalBlock(scope: !401, file: !3, line: 1153, column: 20)
!406 = !DILocation(line: 1154, column: 17, scope: !405)
!407 = !DILocation(line: 1159, column: 21, scope: !408)
!408 = distinct !DILexicalBlock(scope: !409, file: !3, line: 1159, column: 21)
!409 = distinct !DILexicalBlock(scope: !404, file: !3, line: 1154, column: 28)
!410 = !DILocation(line: 1159, column: 38, scope: !408)
!411 = !DILocation(line: 1159, column: 21, scope: !409)
!412 = !DILocation(line: 1160, column: 34, scope: !413)
!413 = distinct !DILexicalBlock(scope: !408, file: !3, line: 1159, column: 46)
!414 = !DILocation(line: 1161, column: 17, scope: !413)
!415 = !DILocation(line: 1162, column: 13, scope: !409)
!416 = !DILocation(line: 1163, column: 9, scope: !405)
!417 = !DILocation(line: 1164, column: 20, scope: !397)
!418 = !DILocation(line: 1165, column: 13, scope: !397)
!419 = !DILocation(line: 1168, column: 1, scope: !397)
!420 = distinct !DISubprogram(name: "writer3", scope: !3, file: !3, line: 1170, type: !163, scopeLine: 1170, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!421 = !DILocation(line: 1172, column: 15, scope: !420)
!422 = !DILocation(line: 1173, column: 22, scope: !420)
!423 = !DILocation(line: 1175, column: 13, scope: !424)
!424 = distinct !DILexicalBlock(scope: !420, file: !3, line: 1175, column: 13)
!425 = !DILocation(line: 1175, column: 13, scope: !420)
!426 = !DILocation(line: 1176, column: 18, scope: !427)
!427 = distinct !DILexicalBlock(scope: !428, file: !3, line: 1176, column: 17)
!428 = distinct !DILexicalBlock(scope: !424, file: !3, line: 1175, column: 20)
!429 = !DILocation(line: 1176, column: 17, scope: !428)
!430 = !DILocation(line: 1181, column: 21, scope: !431)
!431 = distinct !DILexicalBlock(scope: !432, file: !3, line: 1181, column: 21)
!432 = distinct !DILexicalBlock(scope: !427, file: !3, line: 1176, column: 28)
!433 = !DILocation(line: 1181, column: 38, scope: !431)
!434 = !DILocation(line: 1181, column: 21, scope: !432)
!435 = !DILocation(line: 1182, column: 34, scope: !436)
!436 = distinct !DILexicalBlock(scope: !431, file: !3, line: 1181, column: 46)
!437 = !DILocation(line: 1183, column: 17, scope: !436)
!438 = !DILocation(line: 1184, column: 13, scope: !432)
!439 = !DILocation(line: 1185, column: 9, scope: !428)
!440 = !DILocation(line: 1186, column: 13, scope: !420)
!441 = !DILocation(line: 1189, column: 1, scope: !420)
!442 = distinct !DISubprogram(name: "writer4", scope: !3, file: !3, line: 1191, type: !163, scopeLine: 1191, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!443 = !DILocation(line: 1193, column: 21, scope: !442)
!444 = !DILocation(line: 1194, column: 15, scope: !442)
!445 = !DILocation(line: 1195, column: 22, scope: !442)
!446 = !DILocation(line: 1197, column: 13, scope: !447)
!447 = distinct !DILexicalBlock(scope: !442, file: !3, line: 1197, column: 13)
!448 = !DILocation(line: 1197, column: 13, scope: !442)
!449 = !DILocation(line: 1198, column: 18, scope: !450)
!450 = distinct !DILexicalBlock(scope: !451, file: !3, line: 1198, column: 17)
!451 = distinct !DILexicalBlock(scope: !447, file: !3, line: 1197, column: 20)
!452 = !DILocation(line: 1198, column: 17, scope: !451)
!453 = !DILocation(line: 1203, column: 21, scope: !454)
!454 = distinct !DILexicalBlock(scope: !455, file: !3, line: 1203, column: 21)
!455 = distinct !DILexicalBlock(scope: !450, file: !3, line: 1198, column: 28)
!456 = !DILocation(line: 1203, column: 38, scope: !454)
!457 = !DILocation(line: 1203, column: 21, scope: !455)
!458 = !DILocation(line: 1204, column: 34, scope: !459)
!459 = distinct !DILexicalBlock(scope: !454, file: !3, line: 1203, column: 46)
!460 = !DILocation(line: 1205, column: 17, scope: !459)
!461 = !DILocation(line: 1206, column: 13, scope: !455)
!462 = !DILocation(line: 1207, column: 9, scope: !451)
!463 = !DILocation(line: 1208, column: 13, scope: !442)
!464 = !DILocation(line: 1211, column: 1, scope: !442)
!465 = distinct !DISubprogram(name: "writer5", scope: !3, file: !3, line: 1215, type: !466, scopeLine: 1215, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!466 = !DISubroutineType(types: !467)
!467 = !{!468, !468}
!468 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!469 = !DILocalVariable(name: "unused", arg: 1, scope: !465, file: !3, line: 1215, type: !468)
!470 = !DILocation(line: 1215, column: 21, scope: !465)
!471 = !DILocation(line: 1216, column: 3, scope: !465)
!472 = !DILocation(line: 1217, column: 3, scope: !465)
!473 = distinct !DISubprogram(name: "writer6", scope: !3, file: !3, line: 1220, type: !466, scopeLine: 1220, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!474 = !DILocalVariable(name: "unused", arg: 1, scope: !473, file: !3, line: 1220, type: !468)
!475 = !DILocation(line: 1220, column: 21, scope: !473)
!476 = !DILocation(line: 1221, column: 3, scope: !473)
!477 = !DILocation(line: 1222, column: 3, scope: !473)
!478 = distinct !DISubprogram(name: "writer7", scope: !3, file: !3, line: 1225, type: !466, scopeLine: 1225, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!479 = !DILocalVariable(name: "unused", arg: 1, scope: !478, file: !3, line: 1225, type: !468)
!480 = !DILocation(line: 1225, column: 21, scope: !478)
!481 = !DILocation(line: 1226, column: 3, scope: !478)
!482 = !DILocation(line: 1227, column: 3, scope: !478)
!483 = distinct !DISubprogram(name: "writer8", scope: !3, file: !3, line: 1230, type: !466, scopeLine: 1230, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!484 = !DILocalVariable(name: "unused", arg: 1, scope: !483, file: !3, line: 1230, type: !468)
!485 = !DILocation(line: 1230, column: 21, scope: !483)
!486 = !DILocation(line: 1231, column: 3, scope: !483)
!487 = !DILocation(line: 1232, column: 3, scope: !483)
!488 = distinct !DISubprogram(name: "writer9", scope: !3, file: !3, line: 1235, type: !466, scopeLine: 1235, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!489 = !DILocalVariable(name: "unused", arg: 1, scope: !488, file: !3, line: 1235, type: !468)
!490 = !DILocation(line: 1235, column: 21, scope: !488)
!491 = !DILocation(line: 1236, column: 3, scope: !488)
!492 = !DILocation(line: 1237, column: 3, scope: !488)
!493 = distinct !DISubprogram(name: "writer10", scope: !3, file: !3, line: 1240, type: !466, scopeLine: 1240, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!494 = !DILocalVariable(name: "unused", arg: 1, scope: !493, file: !3, line: 1240, type: !468)
!495 = !DILocation(line: 1240, column: 22, scope: !493)
!496 = !DILocation(line: 1241, column: 3, scope: !493)
!497 = !DILocation(line: 1242, column: 3, scope: !493)
!498 = distinct !DISubprogram(name: "writer11", scope: !3, file: !3, line: 1245, type: !466, scopeLine: 1245, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!499 = !DILocalVariable(name: "unused", arg: 1, scope: !498, file: !3, line: 1245, type: !468)
!500 = !DILocation(line: 1245, column: 22, scope: !498)
!501 = !DILocation(line: 1246, column: 3, scope: !498)
!502 = !DILocation(line: 1247, column: 3, scope: !498)
!503 = distinct !DISubprogram(name: "writer12", scope: !3, file: !3, line: 1250, type: !466, scopeLine: 1250, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!504 = !DILocalVariable(name: "unused", arg: 1, scope: !503, file: !3, line: 1250, type: !468)
!505 = !DILocation(line: 1250, column: 22, scope: !503)
!506 = !DILocation(line: 1251, column: 3, scope: !503)
!507 = !DILocation(line: 1252, column: 3, scope: !503)
!508 = distinct !DISubprogram(name: "writer13", scope: !3, file: !3, line: 1255, type: !466, scopeLine: 1255, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!509 = !DILocalVariable(name: "unused", arg: 1, scope: !508, file: !3, line: 1255, type: !468)
!510 = !DILocation(line: 1255, column: 22, scope: !508)
!511 = !DILocation(line: 1256, column: 3, scope: !508)
!512 = !DILocation(line: 1257, column: 3, scope: !508)
!513 = distinct !DISubprogram(name: "writer14", scope: !3, file: !3, line: 1260, type: !466, scopeLine: 1260, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!514 = !DILocalVariable(name: "unused", arg: 1, scope: !513, file: !3, line: 1260, type: !468)
!515 = !DILocation(line: 1260, column: 22, scope: !513)
!516 = !DILocation(line: 1261, column: 3, scope: !513)
!517 = !DILocation(line: 1262, column: 3, scope: !513)
!518 = distinct !DISubprogram(name: "writer15", scope: !3, file: !3, line: 1265, type: !466, scopeLine: 1265, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!519 = !DILocalVariable(name: "unused", arg: 1, scope: !518, file: !3, line: 1265, type: !468)
!520 = !DILocation(line: 1265, column: 22, scope: !518)
!521 = !DILocation(line: 1266, column: 3, scope: !518)
!522 = !DILocation(line: 1267, column: 3, scope: !518)
!523 = distinct !DISubprogram(name: "writer16", scope: !3, file: !3, line: 1270, type: !466, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!524 = !DILocalVariable(name: "unused", arg: 1, scope: !523, file: !3, line: 1270, type: !468)
!525 = !DILocation(line: 1270, column: 22, scope: !523)
!526 = !DILocation(line: 1271, column: 3, scope: !523)
!527 = !DILocation(line: 1272, column: 3, scope: !523)
!528 = distinct !DISubprogram(name: "writer17", scope: !3, file: !3, line: 1275, type: !466, scopeLine: 1275, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!529 = !DILocalVariable(name: "unused", arg: 1, scope: !528, file: !3, line: 1275, type: !468)
!530 = !DILocation(line: 1275, column: 22, scope: !528)
!531 = !DILocation(line: 1276, column: 3, scope: !528)
!532 = !DILocation(line: 1277, column: 3, scope: !528)
!533 = distinct !DISubprogram(name: "writer18", scope: !3, file: !3, line: 1280, type: !466, scopeLine: 1280, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!534 = !DILocalVariable(name: "unused", arg: 1, scope: !533, file: !3, line: 1280, type: !468)
!535 = !DILocation(line: 1280, column: 22, scope: !533)
!536 = !DILocation(line: 1281, column: 3, scope: !533)
!537 = !DILocation(line: 1282, column: 3, scope: !533)
!538 = distinct !DISubprogram(name: "writer19", scope: !3, file: !3, line: 1285, type: !466, scopeLine: 1285, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!539 = !DILocalVariable(name: "unused", arg: 1, scope: !538, file: !3, line: 1285, type: !468)
!540 = !DILocation(line: 1285, column: 22, scope: !538)
!541 = !DILocation(line: 1286, column: 3, scope: !538)
!542 = !DILocation(line: 1287, column: 3, scope: !538)
!543 = distinct !DISubprogram(name: "writer20", scope: !3, file: !3, line: 1290, type: !466, scopeLine: 1290, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!544 = !DILocalVariable(name: "unused", arg: 1, scope: !543, file: !3, line: 1290, type: !468)
!545 = !DILocation(line: 1290, column: 22, scope: !543)
!546 = !DILocation(line: 1291, column: 3, scope: !543)
!547 = !DILocation(line: 1292, column: 3, scope: !543)
!548 = distinct !DISubprogram(name: "writer21", scope: !3, file: !3, line: 1295, type: !466, scopeLine: 1295, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!549 = !DILocalVariable(name: "unused", arg: 1, scope: !548, file: !3, line: 1295, type: !468)
!550 = !DILocation(line: 1295, column: 22, scope: !548)
!551 = !DILocation(line: 1296, column: 3, scope: !548)
!552 = !DILocation(line: 1297, column: 3, scope: !548)
!553 = distinct !DISubprogram(name: "writer22", scope: !3, file: !3, line: 1300, type: !466, scopeLine: 1300, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!554 = !DILocalVariable(name: "unused", arg: 1, scope: !553, file: !3, line: 1300, type: !468)
!555 = !DILocation(line: 1300, column: 22, scope: !553)
!556 = !DILocation(line: 1301, column: 3, scope: !553)
!557 = !DILocation(line: 1302, column: 3, scope: !553)
!558 = distinct !DISubprogram(name: "writer23", scope: !3, file: !3, line: 1305, type: !466, scopeLine: 1305, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!559 = !DILocalVariable(name: "unused", arg: 1, scope: !558, file: !3, line: 1305, type: !468)
!560 = !DILocation(line: 1305, column: 22, scope: !558)
!561 = !DILocation(line: 1306, column: 3, scope: !558)
!562 = !DILocation(line: 1307, column: 3, scope: !558)
!563 = distinct !DISubprogram(name: "writer24", scope: !3, file: !3, line: 1310, type: !466, scopeLine: 1310, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!564 = !DILocalVariable(name: "unused", arg: 1, scope: !563, file: !3, line: 1310, type: !468)
!565 = !DILocation(line: 1310, column: 22, scope: !563)
!566 = !DILocation(line: 1311, column: 3, scope: !563)
!567 = !DILocation(line: 1312, column: 3, scope: !563)
!568 = distinct !DISubprogram(name: "writer25", scope: !3, file: !3, line: 1315, type: !466, scopeLine: 1315, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!569 = !DILocalVariable(name: "unused", arg: 1, scope: !568, file: !3, line: 1315, type: !468)
!570 = !DILocation(line: 1315, column: 22, scope: !568)
!571 = !DILocation(line: 1316, column: 3, scope: !568)
!572 = !DILocation(line: 1317, column: 3, scope: !568)
!573 = distinct !DISubprogram(name: "writer26", scope: !3, file: !3, line: 1320, type: !466, scopeLine: 1320, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!574 = !DILocalVariable(name: "unused", arg: 1, scope: !573, file: !3, line: 1320, type: !468)
!575 = !DILocation(line: 1320, column: 22, scope: !573)
!576 = !DILocation(line: 1321, column: 3, scope: !573)
!577 = !DILocation(line: 1322, column: 3, scope: !573)
!578 = distinct !DISubprogram(name: "writer27", scope: !3, file: !3, line: 1325, type: !466, scopeLine: 1325, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!579 = !DILocalVariable(name: "unused", arg: 1, scope: !578, file: !3, line: 1325, type: !468)
!580 = !DILocation(line: 1325, column: 22, scope: !578)
!581 = !DILocation(line: 1326, column: 3, scope: !578)
!582 = !DILocation(line: 1327, column: 3, scope: !578)
!583 = distinct !DISubprogram(name: "writer28", scope: !3, file: !3, line: 1330, type: !466, scopeLine: 1330, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!584 = !DILocalVariable(name: "unused", arg: 1, scope: !583, file: !3, line: 1330, type: !468)
!585 = !DILocation(line: 1330, column: 22, scope: !583)
!586 = !DILocation(line: 1331, column: 3, scope: !583)
!587 = !DILocation(line: 1332, column: 3, scope: !583)
!588 = distinct !DISubprogram(name: "writer29", scope: !3, file: !3, line: 1335, type: !466, scopeLine: 1335, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!589 = !DILocalVariable(name: "unused", arg: 1, scope: !588, file: !3, line: 1335, type: !468)
!590 = !DILocation(line: 1335, column: 22, scope: !588)
!591 = !DILocation(line: 1336, column: 3, scope: !588)
!592 = !DILocation(line: 1337, column: 3, scope: !588)
!593 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 1339, type: !163, scopeLine: 1339, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!594 = !DILocation(line: 1340, column: 10, scope: !593)
!595 = !DILocation(line: 1341, column: 16, scope: !593)
!596 = !DILocation(line: 1342, column: 26, scope: !593)
!597 = !DILocation(line: 1343, column: 26, scope: !593)
!598 = !DILocation(line: 1344, column: 26, scope: !593)
!599 = !DILocation(line: 1345, column: 26, scope: !593)
!600 = !DILocation(line: 1346, column: 1, scope: !593)
!601 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 1348, type: !602, scopeLine: 1348, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!602 = !DISubroutineType(types: !603)
!603 = !{!10}
!604 = !DILocation(line: 1350, column: 9, scope: !601)
!605 = !DILocation(line: 1351, column: 16, scope: !601)
!606 = !DILocation(line: 1352, column: 26, scope: !601)
!607 = !DILocation(line: 1353, column: 26, scope: !601)
!608 = !DILocation(line: 1354, column: 26, scope: !601)
!609 = !DILocation(line: 1355, column: 26, scope: !601)
!610 = !DILocation(line: 1357, column: 3, scope: !601)
