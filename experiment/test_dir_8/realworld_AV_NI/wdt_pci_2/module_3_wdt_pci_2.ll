; ModuleID = 'module_2_wdt_pci_2.ll'
source_filename = "wdt_pci_2.c"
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
@test_global_condition1 = dso_local global i32 0, align 4, !dbg !60
@test_global_var1 = dso_local global i32 0, align 4, !dbg !54
@test_global_condition2 = dso_local global i32 0, align 4, !dbg !62
@test_global_var2 = dso_local global i32 0, align 4, !dbg !56
@count = dso_local global i32 0, align 4, !dbg !45
@cnt1 = dso_local global i32 0, align 4, !dbg !33
@cnt2 = dso_local global i32 0, align 4, !dbg !35
@cnt5 = dso_local global i32 0, align 4, !dbg !41
@test_global_array = dso_local global [10 x i32] zeroinitializer, align 16, !dbg !49
@cnt3 = dso_local global i32 0, align 4, !dbg !37
@test_global_condition3 = dso_local global i32 0, align 4, !dbg !64
@test_global_condition4 = dso_local global i32 0, align 4, !dbg !66
@cnt4 = dso_local global i32 0, align 4, !dbg !39
@cnt6 = dso_local global i32 0, align 4, !dbg !43
@jiffies = dso_local global i64 0, align 8, !dbg !15
@dev_count = dso_local global i32 0, align 4, !dbg !18
@io = dso_local global i32 0, align 4, !dbg !27
@irq = dso_local global i32 0, align 4, !dbg !29
@buf = dso_local global i32 0, align 4, !dbg !47
@test_global_var3 = dso_local global i32 0, align 4, !dbg !58
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [6 x void ()*] [void ()* @closer1, void ()* @closer2, void ()* @closer3, void ()* @writer1, void ()* @writer2, void ()* @writer3]
@__thread_functions__ = constant void ()** getelementptr inbounds ([6 x void ()*], [6 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 6
@__thread_priorities_internal_array = private constant [6 x i32] [i32 2, i32 2, i32 4, i32 4, i32 4, i32 1]
@__thread_priorities__ = constant i32* getelementptr inbounds ([6 x i32], [6 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_lock(i32 %l) #0 !dbg !72 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !75, metadata !DIExpression()), !dbg !76
  br label %do.body, !dbg !77

do.body:                                          ; preds = %entry
  br label %while.cond, !dbg !78

while.cond:                                       ; preds = %while.body, %do.body
  %0 = load i32, i32* %l.addr, align 4, !dbg !80
  %tobool = icmp ne i32 %0, 0, !dbg !78
  br i1 %tobool, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  br label %while.cond, !dbg !78, !llvm.loop !81

while.end:                                        ; preds = %while.cond
  br label %do.end, !dbg !84

do.end:                                           ; preds = %while.end
  ret void, !dbg !85
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_unlock(i32 %l) #0 !dbg !86 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !87, metadata !DIExpression()), !dbg !88
  br label %do.body, !dbg !89

do.body:                                          ; preds = %entry
  store i32 0, i32* %l.addr, align 4, !dbg !90
  br label %do.end, !dbg !92

do.end:                                           ; preds = %do.body
  ret void, !dbg !93
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @outb(i32 %v, i32 %l) #0 !dbg !94 {
entry:
  %v.addr = alloca i32, align 4
  %l.addr = alloca i32, align 4
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !97, metadata !DIExpression()), !dbg !98
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !99, metadata !DIExpression()), !dbg !100
  br label %do.body, !dbg !101

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %v.addr, align 4, !dbg !102
  store i32 %0, i32* %l.addr, align 4, !dbg !104
  br label %do.end, !dbg !105

do.end:                                           ; preds = %do.body
  ret void, !dbg !106
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @udelay(i32 %t) #0 !dbg !107 {
entry:
  %t.addr = alloca i32, align 4
  store i32 %t, i32* %t.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %t.addr, metadata !108, metadata !DIExpression()), !dbg !109
  br label %do.body, !dbg !110

do.body:                                          ; preds = %entry
  br label %do.end, !dbg !111

do.end:                                           ; preds = %do.body
  ret void, !dbg !113
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @clear_bit(i32 %unused, i32 %v) #0 !dbg !114 {
entry:
  %unused.addr = alloca i32, align 4
  %v.addr = alloca i32, align 4
  store i32 %unused, i32* %unused.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %unused.addr, metadata !115, metadata !DIExpression()), !dbg !116
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !117, metadata !DIExpression()), !dbg !118
  br label %do.body, !dbg !119

do.body:                                          ; preds = %entry
  store i32 0, i32* %v.addr, align 4, !dbg !120
  br label %do.end, !dbg !122

do.end:                                           ; preds = %do.body
  ret void, !dbg !123
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @up(i32 %a) #0 !dbg !124 {
entry:
  %a.addr = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !125, metadata !DIExpression()), !dbg !126
  br label %do.body, !dbg !127

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %a.addr, align 4, !dbg !128
  %add = add nsw i32 %0, 1, !dbg !128
  store i32 %add, i32* %a.addr, align 4, !dbg !128
  br label %do.end, !dbg !130

do.end:                                           ; preds = %do.body
  ret void, !dbg !131
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdt_ctr_mode(i32 %ctr, i32 %mode) #0 !dbg !132 {
entry:
  %ctr.addr = alloca i32, align 4
  %mode.addr = alloca i32, align 4
  store i32 %ctr, i32* %ctr.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %ctr.addr, metadata !133, metadata !DIExpression()), !dbg !134
  store i32 %mode, i32* %mode.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %mode.addr, metadata !135, metadata !DIExpression()), !dbg !136
  br label %do.body, !dbg !137

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %ctr.addr, align 4, !dbg !138
  %mul = mul nsw i32 %0, 2, !dbg !140
  %mul1 = mul nsw i32 %mul, 2, !dbg !141
  %mul2 = mul nsw i32 %mul1, 2, !dbg !142
  %mul3 = mul nsw i32 %mul2, 2, !dbg !143
  %mul4 = mul nsw i32 %mul3, 2, !dbg !144
  %mul5 = mul nsw i32 %mul4, 2, !dbg !145
  %1 = load i32, i32* %ctr.addr, align 4, !dbg !146
  call void @outb(i32 %1, i32 0), !dbg !146
  br label %do.end, !dbg !147

do.end:                                           ; preds = %do.body
  ret void, !dbg !148
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdt_ctr_load(i32 %ctr, i32 %val) #0 !dbg !149 {
entry:
  %ctr.addr = alloca i32, align 4
  %val.addr = alloca i32, align 4
  store i32 %ctr, i32* %ctr.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %ctr.addr, metadata !150, metadata !DIExpression()), !dbg !151
  store i32 %val, i32* %val.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %val.addr, metadata !152, metadata !DIExpression()), !dbg !153
  br label %do.body, !dbg !154

do.body:                                          ; preds = %entry
  br label %do.end, !dbg !155

do.end:                                           ; preds = %do.body
  ret void, !dbg !157
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_stop() #0 !dbg !158 {
entry:
  br label %do.body, !dbg !161

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @wdtpci_lock, align 4, !dbg !162
  call void @spin_lock(i32 %0), !dbg !164
  %1 = load i8, i8* @wdt_dc_port, align 1, !dbg !165
  call void @wdt_ctr_load(i32 2, i32 0), !dbg !166
  %2 = load i32, i32* @wdtpci_lock, align 4, !dbg !167
  call void @spin_unlock(i32 %2), !dbg !168
  br label %do.end, !dbg !169

do.end:                                           ; preds = %do.body
  ret void, !dbg !170
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_ping() #0 !dbg !171 {
entry:
  br label %do.body, !dbg !172

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @wdtpci_lock, align 4, !dbg !173
  call void @spin_lock(i32 %0), !dbg !175
  %1 = load i8, i8* @wdt_dc_port, align 1, !dbg !176
  call void @wdt_ctr_mode(i32 1, i32 2), !dbg !177
  %2 = load i32, i32* @wd_heartbeat, align 4, !dbg !178
  call void @wdt_ctr_load(i32 1, i32 %2), !dbg !179
  %3 = load i8, i8* @wdt_dc_port, align 1, !dbg !180
  %conv = sext i8 %3 to i32, !dbg !180
  call void @outb(i32 0, i32 %conv), !dbg !180
  %4 = load i32, i32* @wdtpci_lock, align 4, !dbg !181
  call void @spin_unlock(i32 %4), !dbg !182
  br label %do.end, !dbg !183

do.end:                                           ; preds = %do.body
  ret void, !dbg !184
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_write(i32 %count) #0 !dbg !185 {
entry:
  %count.addr = alloca i32, align 4
  store i32 %count, i32* %count.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addr, metadata !186, metadata !DIExpression()), !dbg !187
  br label %do.body, !dbg !188

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %count.addr, align 4, !dbg !189
  %tobool = icmp ne i32 %0, 0, !dbg !189
  br i1 %tobool, label %if.then, label %if.end6, !dbg !192

if.then:                                          ; preds = %do.body
  %1 = load i32, i32* @nowayout, align 4, !dbg !193
  %tobool1 = icmp ne i32 %1, 0, !dbg !193
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !196

if.then2:                                         ; preds = %if.then
  store i32 0, i32* @expect_close, align 4, !dbg !197
  %2 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !199
  %conv = sext i8 %2 to i32, !dbg !199
  %cmp = icmp eq i32 %conv, 86, !dbg !201
  br i1 %cmp, label %if.then4, label %if.end, !dbg !202

if.then4:                                         ; preds = %if.then2
  store i32 42, i32* @expect_close, align 4, !dbg !203
  br label %if.end, !dbg !205

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !206

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !207

if.end6:                                          ; preds = %if.end5, %do.body
  br label %do.end, !dbg !208

do.end:                                           ; preds = %if.end6
  ret void, !dbg !209
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_release() #0 !dbg !210 {
entry:
  br label %do.body, !dbg !211

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @expect_close, align 4, !dbg !212
  %cmp = icmp ne i32 %0, 42, !dbg !215
  br i1 %cmp, label %if.then, label %if.else, !dbg !216

if.then:                                          ; preds = %do.body
  br label %if.end, !dbg !217

if.else:                                          ; preds = %do.body
  call void @wdtpci_stop(), !dbg !219
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  store i32 0, i32* @expect_close, align 4, !dbg !221
  %1 = load i32, i32* @open_sem, align 4, !dbg !222
  call void @up(i32 %1), !dbg !223
  br label %do.end, !dbg !224

do.end:                                           ; preds = %if.end
  ret void, !dbg !225
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @JudgeCondi() #0 !dbg !226 {
entry:
  %reader1 = alloca i32, align 4
  %reader2 = alloca i32, align 4
  %reader3 = alloca i32, align 4
  %reader4 = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %reader1, metadata !227, metadata !DIExpression()), !dbg !228
  call void @llvm.dbg.declare(metadata i32* %reader2, metadata !229, metadata !DIExpression()), !dbg !230
  call void @llvm.dbg.declare(metadata i32* %reader3, metadata !231, metadata !DIExpression()), !dbg !232
  call void @llvm.dbg.declare(metadata i32* %reader4, metadata !233, metadata !DIExpression()), !dbg !234
  %0 = load i32, i32* @test_global_condition1, align 4, !dbg !235
  %cmp = icmp eq i32 %0, 1, !dbg !237
  br i1 %cmp, label %if.then, label %if.end, !dbg !238

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @test_global_var1, align 4, !dbg !239
  store i32 %1, i32* %reader1, align 4, !dbg !240
  br label %if.end, !dbg !241

if.end:                                           ; preds = %if.then, %entry
  %2 = load i32, i32* @test_global_condition2, align 4, !dbg !242
  %cmp1 = icmp eq i32 %2, 1, !dbg !244
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !245

if.then2:                                         ; preds = %if.end
  %3 = load i32, i32* @test_global_var1, align 4, !dbg !246
  store i32 %3, i32* %reader2, align 4, !dbg !247
  br label %if.end3, !dbg !248

if.end3:                                          ; preds = %if.then2, %if.end
  %4 = load i32, i32* @test_global_var2, align 4, !dbg !249
  store i32 %4, i32* %reader3, align 4, !dbg !250
  %5 = load i32, i32* @test_global_var2, align 4, !dbg !251
  store i32 %5, i32* %reader4, align 4, !dbg !252
  ret void, !dbg !253
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer1() #0 !dbg !254 {
entry:
  call void @_sym_notify_basic_block(i64 93184880)
  %reader1.i = alloca i32, align 4
  %reader2.i = alloca i32, align 4
  %reader3.i = alloca i32, align 4
  %reader4.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !255
  call void @__schedule__(i32 28, i32 999, i32 0, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !255
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !255
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !256
  call void @__schedule__(i32 29, i32 1000, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !256
  store i32 42, i32* @expect_close, align 4, !dbg !256
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !257
  call void @__schedule__(i32 30, i32 1001, i32 0, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !257
  store i32 1, i32* @count, align 4, !dbg !257
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !258
  call void @__schedule__(i32 31, i32 1003, i32 0, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !258
  %1 = load i32, i32* @count, align 4, !dbg !258
  %2 = icmp eq i8* null, %0, !dbg !258
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !258

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !258
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !258
  br label %entry.split.split, !dbg !258

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !258
  %tobool = icmp ne i32 %1, 0, !dbg !258
  %6 = icmp eq i8* null, %5, !dbg !260
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !260

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 93188064, i32 0, i32 0, i32 1003), !dbg !260
  br label %entry.split.split.split.split, !dbg !260

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !260

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93185664), !dbg !261
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !261
  call void @__schedule__(i32 32, i32 1004, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !261
  %8 = load i32, i32* @nowayout, align 4, !dbg !261
  %9 = icmp eq i8* null, %7, !dbg !261
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !261

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !261
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !261
  br label %if.then.split.split, !dbg !261

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !261
  %tobool1 = icmp ne i32 %8, 0, !dbg !261
  %13 = icmp eq i8* null, %12, !dbg !264
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !264

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 93188592, i32 1, i32 0, i32 1004), !dbg !264
  br label %if.then.split.split.split.split, !dbg !264

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !264

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93185744), !dbg !265
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !265
  call void @__schedule__(i32 33, i32 1009, i32 0, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !265
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !265
  %16 = icmp eq i8* null, %14, !dbg !265
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !265

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !265
  br label %if.then2.split.split, !dbg !265

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !265
  %conv = sext i8 %15 to i32, !dbg !265
  %19 = icmp eq i8* null, %18, !dbg !268
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !268

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !268
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !268
  br label %if.then2.split.split.split.split, !dbg !268

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !268
  %cmp = icmp ne i32 %conv, 86, !dbg !268
  %23 = icmp eq i8* null, %22, !dbg !269
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !269

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 93189280, i32 2, i32 0, i32 1009), !dbg !269
  br label %if.then2.split.split.split.split.split.split, !dbg !269

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !269

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93185824), !dbg !270
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !270
  call void @__schedule__(i32 34, i32 1010, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !270
  store i32 0, i32* @expect_close, align 4, !dbg !270
  br label %if.end, !dbg !272

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93185904), !dbg !273
  br label %if.end5, !dbg !273

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93185984), !dbg !274
  %24 = bitcast i32* %reader1.i to i8*, !dbg !274
  %25 = bitcast i32* %reader2.i to i8*, !dbg !274
  %26 = bitcast i32* %reader3.i to i8*, !dbg !274
  %27 = bitcast i32* %reader4.i to i8*, !dbg !274
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i1 true), !dbg !276
  call void @__schedule__(i32 35, i32 990, i32 0, i32 0, i8* bitcast (i32* @test_global_condition1 to i8*), i32 4), !dbg !276
  %29 = load i32, i32* @test_global_condition1, align 4, !dbg !276
  %30 = icmp eq i8* null, %28, !dbg !277
  br i1 %30, label %if.end5.split.split, label %if.end5.split, !dbg !277

if.end5.split:                                    ; preds = %if.end5
  %31 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !277
  %32 = call i8* @_sym_build_equal(i8* %28, i8* %31), !dbg !277
  br label %if.end5.split.split, !dbg !277

if.end5.split.split:                              ; preds = %if.end5.split, %if.end5
  %33 = phi i8* [ null, %if.end5 ], [ %32, %if.end5.split ], !dbg !277
  %cmp.i = icmp eq i32 %29, 1, !dbg !277
  %34 = icmp eq i8* null, %33, !dbg !278
  br i1 %34, label %if.end5.split.split.split.split, label %if.end5.split.split.split, !dbg !278

if.end5.split.split.split:                        ; preds = %if.end5.split.split
  call void @_sym_push_path_constraint_schedule(i8* %33, i1 %cmp.i, i64 93325040, i32 3, i32 0, i32 990), !dbg !278
  br label %if.end5.split.split.split.split, !dbg !278

if.end5.split.split.split.split:                  ; preds = %if.end5.split.split.split, %if.end5.split.split
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !278

if.then.i:                                        ; preds = %if.end5.split.split.split.split
  call void @_sym_notify_basic_block(i64 93349984), !dbg !279
  %35 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !279
  call void @__schedule__(i32 36, i32 990, i32 0, i32 0, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !279
  %36 = load i32, i32* @test_global_var1, align 4, !dbg !279
  %37 = ptrtoint i32* %reader1.i to i64, !dbg !280
  call void @_sym_write_memory(i64 %37, i64 4, i8* %35, i1 true), !dbg !280
  %38 = bitcast i32* %reader1.i to i8*, !dbg !280
  call void @__schedule__(i32 37, i32 990, i32 0, i32 1, i8* %38, i32 4), !dbg !280
  store i32 %36, i32* %reader1.i, align 4, !dbg !280
  br label %if.end.i, !dbg !281

if.end.i:                                         ; preds = %if.then.i, %if.end5.split.split.split.split
  call void @_sym_notify_basic_block(i64 93325280), !dbg !282
  %39 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i1 true), !dbg !282
  call void @__schedule__(i32 38, i32 991, i32 0, i32 0, i8* bitcast (i32* @test_global_condition2 to i8*), i32 4), !dbg !282
  %40 = load i32, i32* @test_global_condition2, align 4, !dbg !282
  %41 = icmp eq i8* null, %39, !dbg !283
  br i1 %41, label %if.end.i.split.split, label %if.end.i.split, !dbg !283

if.end.i.split:                                   ; preds = %if.end.i
  %42 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !283
  %43 = call i8* @_sym_build_equal(i8* %39, i8* %42), !dbg !283
  br label %if.end.i.split.split, !dbg !283

if.end.i.split.split:                             ; preds = %if.end.i.split, %if.end.i
  %44 = phi i8* [ null, %if.end.i ], [ %43, %if.end.i.split ], !dbg !283
  %cmp1.i = icmp eq i32 %40, 1, !dbg !283
  %45 = icmp eq i8* null, %44, !dbg !284
  br i1 %45, label %if.end.i.split.split.split.split, label %if.end.i.split.split.split, !dbg !284

if.end.i.split.split.split:                       ; preds = %if.end.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %44, i1 %cmp1.i, i64 93335392, i32 4, i32 0, i32 991), !dbg !284
  br label %if.end.i.split.split.split.split, !dbg !284

if.end.i.split.split.split.split:                 ; preds = %if.end.i.split.split.split, %if.end.i.split.split
  br i1 %cmp1.i, label %if.then2.i, label %JudgeCondi.exit, !dbg !284

if.then2.i:                                       ; preds = %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 93349488), !dbg !285
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !285
  call void @__schedule__(i32 39, i32 991, i32 0, i32 0, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !285
  %47 = load i32, i32* @test_global_var1, align 4, !dbg !285
  %48 = ptrtoint i32* %reader2.i to i64, !dbg !286
  call void @_sym_write_memory(i64 %48, i64 4, i8* %46, i1 true), !dbg !286
  %49 = bitcast i32* %reader2.i to i8*, !dbg !286
  call void @__schedule__(i32 40, i32 991, i32 0, i32 1, i8* %49, i32 4), !dbg !286
  store i32 %47, i32* %reader2.i, align 4, !dbg !286
  br label %JudgeCondi.exit, !dbg !287

JudgeCondi.exit:                                  ; preds = %if.then2.i, %if.end.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 93340448), !dbg !288
  %50 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !288
  call void @__schedule__(i32 41, i32 993, i32 0, i32 0, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !288
  %51 = load i32, i32* @test_global_var2, align 4, !dbg !288
  %52 = ptrtoint i32* %reader3.i to i64, !dbg !289
  call void @_sym_write_memory(i64 %52, i64 4, i8* %50, i1 true), !dbg !289
  %53 = bitcast i32* %reader3.i to i8*, !dbg !289
  call void @__schedule__(i32 42, i32 993, i32 0, i32 1, i8* %53, i32 4), !dbg !289
  store i32 %51, i32* %reader3.i, align 4, !dbg !289
  %54 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !290
  call void @__schedule__(i32 43, i32 994, i32 0, i32 0, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !290
  %55 = load i32, i32* @test_global_var2, align 4, !dbg !290
  %56 = ptrtoint i32* %reader4.i to i64, !dbg !291
  call void @_sym_write_memory(i64 %56, i64 4, i8* %54, i1 true), !dbg !291
  %57 = bitcast i32* %reader4.i to i8*, !dbg !291
  call void @__schedule__(i32 44, i32 994, i32 0, i32 1, i8* %57, i32 4), !dbg !291
  store i32 %55, i32* %reader4.i, align 4, !dbg !291
  %58 = bitcast i32* %reader1.i to i8*, !dbg !292
  %59 = bitcast i32* %reader2.i to i8*, !dbg !292
  %60 = bitcast i32* %reader3.i to i8*, !dbg !292
  %61 = bitcast i32* %reader4.i to i8*, !dbg !292
  br label %if.end6, !dbg !293

if.end6:                                          ; preds = %JudgeCondi.exit, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93186064), !dbg !294
  %62 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !294
  call void @__schedule__(i32 45, i32 1017, i32 0, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !294
  %63 = load i32, i32* @expect_close, align 4, !dbg !294
  %64 = icmp eq i8* null, %62, !dbg !296
  br i1 %64, label %if.end6.split.split, label %if.end6.split, !dbg !296

if.end6.split:                                    ; preds = %if.end6
  %65 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !296
  %66 = call i8* @_sym_build_not_equal(i8* %62, i8* %65), !dbg !296
  br label %if.end6.split.split, !dbg !296

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %67 = phi i8* [ null, %if.end6 ], [ %66, %if.end6.split ], !dbg !296
  %cmp7 = icmp ne i32 %63, 42, !dbg !296
  %68 = icmp eq i8* null, %67, !dbg !297
  br i1 %68, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !297

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %67, i1 %cmp7, i64 93190704, i32 5, i32 0, i32 1017), !dbg !297
  br label %if.end6.split.split.split.split, !dbg !297

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !297

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 93186144), !dbg !298
  br label %if.end10, !dbg !298

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 93186224)
  br label %if.end10

if.end10:                                         ; preds = %if.else, %if.then9
  call void @_sym_notify_basic_block(i64 93186304), !dbg !300
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !300
  call void @__schedule__(i32 46, i32 1022, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !300
  store i32 0, i32* @expect_close, align 4, !dbg !300
  %69 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !301
  call void @__schedule__(i32 47, i32 1024, i32 0, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !301
  %70 = load i32, i32* @cnt1, align 4, !dbg !301
  %71 = icmp eq i8* null, %69, !dbg !301
  br i1 %71, label %if.end10.split.split, label %if.end10.split, !dbg !301

if.end10.split:                                   ; preds = %if.end10
  %72 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !301
  %73 = call i8* @_sym_build_add(i8* %69, i8* %72), !dbg !301
  br label %if.end10.split.split, !dbg !301

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %74 = phi i8* [ null, %if.end10 ], [ %73, %if.end10.split ], !dbg !301
  %inc = add nsw i32 %70, 1, !dbg !301
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %74, i1 true), !dbg !301
  call void @__schedule__(i32 48, i32 1024, i32 0, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !301
  store i32 %inc, i32* @cnt1, align 4, !dbg !301
  call void @__schedule__(i32 -1, i32 1026, i32 0, i32 3, i8* null, i32 -1), !dbg !302
  ret void, !dbg !302
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer2() #0 !dbg !303 {
entry:
  call void @_sym_notify_basic_block(i64 93191792), !dbg !304
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !304
  call void @__schedule__(i32 49, i32 1030, i32 1, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !304
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !304
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !305
  call void @__schedule__(i32 50, i32 1031, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !305
  store i32 42, i32* @expect_close, align 4, !dbg !305
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !306
  call void @__schedule__(i32 51, i32 1032, i32 1, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !306
  store i32 1, i32* @count, align 4, !dbg !306
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !307
  call void @__schedule__(i32 52, i32 1034, i32 1, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !307
  %1 = load i32, i32* @count, align 4, !dbg !307
  %2 = icmp eq i8* null, %0, !dbg !307
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !307

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !307
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !307
  br label %entry.split.split, !dbg !307

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !307
  %tobool = icmp ne i32 %1, 0, !dbg !307
  %6 = icmp eq i8* null, %5, !dbg !309
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !309

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 93195504, i32 6, i32 1, i32 1034), !dbg !309
  br label %entry.split.split.split.split, !dbg !309

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !309

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93193104), !dbg !310
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !310
  call void @__schedule__(i32 53, i32 1035, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !310
  %8 = load i32, i32* @nowayout, align 4, !dbg !310
  %9 = icmp eq i8* null, %7, !dbg !310
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !310

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !310
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !310
  br label %if.then.split.split, !dbg !310

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !310
  %tobool1 = icmp ne i32 %8, 0, !dbg !310
  %13 = icmp eq i8* null, %12, !dbg !313
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !313

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 93196032, i32 7, i32 1, i32 1035), !dbg !313
  br label %if.then.split.split.split.split, !dbg !313

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !313

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93193184), !dbg !314
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !314
  call void @__schedule__(i32 54, i32 1040, i32 1, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !314
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !314
  %16 = icmp eq i8* null, %14, !dbg !314
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !314

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !314
  br label %if.then2.split.split, !dbg !314

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !314
  %conv = sext i8 %15 to i32, !dbg !314
  %19 = icmp eq i8* null, %18, !dbg !317
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !317

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !317
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !317
  br label %if.then2.split.split.split.split, !dbg !317

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !317
  %cmp = icmp ne i32 %conv, 86, !dbg !317
  %23 = icmp eq i8* null, %22, !dbg !318
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !318

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 93196720, i32 8, i32 1, i32 1040), !dbg !318
  br label %if.then2.split.split.split.split.split.split, !dbg !318

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !318

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93193264), !dbg !319
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !319
  call void @__schedule__(i32 55, i32 1041, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !319
  store i32 0, i32* @expect_close, align 4, !dbg !319
  br label %if.end, !dbg !321

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93193344), !dbg !322
  br label %if.end5, !dbg !322

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93193424), !dbg !323
  br label %if.end6, !dbg !323

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93193504), !dbg !324
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !324
  call void @__schedule__(i32 56, i32 1047, i32 1, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !324
  %25 = load i32, i32* @expect_close, align 4, !dbg !324
  %26 = icmp eq i8* null, %24, !dbg !326
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !326

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !326
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !326
  br label %if.end6.split.split, !dbg !326

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !326
  %cmp7 = icmp ne i32 %25, 42, !dbg !326
  %30 = icmp eq i8* null, %29, !dbg !327
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !327

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 93197968, i32 9, i32 1, i32 1047), !dbg !327
  br label %if.end6.split.split.split.split, !dbg !327

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !327

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 93193584), !dbg !328
  br label %if.end10, !dbg !328

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 93193664)
  br label %if.end10

if.end10:                                         ; preds = %if.else, %if.then9
  call void @_sym_notify_basic_block(i64 93193744), !dbg !330
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !330
  call void @__schedule__(i32 57, i32 1052, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !330
  store i32 0, i32* @expect_close, align 4, !dbg !330
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !331
  call void @__schedule__(i32 58, i32 1054, i32 1, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !331
  %32 = load i32, i32* @cnt2, align 4, !dbg !331
  %33 = icmp eq i8* null, %31, !dbg !331
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !331

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !331
  %35 = call i8* @_sym_build_add(i8* %31, i8* %34), !dbg !331
  br label %if.end10.split.split, !dbg !331

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !331
  %inc = add nsw i32 %32, 1, !dbg !331
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %36, i1 true), !dbg !331
  call void @__schedule__(i32 59, i32 1054, i32 1, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !331
  store i32 %inc, i32* @cnt2, align 4, !dbg !331
  call void @__schedule__(i32 -1, i32 1056, i32 1, i32 3, i8* null, i32 -1), !dbg !332
  ret void, !dbg !332
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer3() #0 !dbg !333 {
entry:
  call void @_sym_notify_basic_block(i64 93199056), !dbg !334
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !334
  call void @__schedule__(i32 60, i32 1060, i32 2, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !334
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !334
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !335
  call void @__schedule__(i32 61, i32 1061, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !335
  store i32 42, i32* @expect_close, align 4, !dbg !335
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !336
  call void @__schedule__(i32 62, i32 1062, i32 2, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !336
  store i32 1, i32* @count, align 4, !dbg !336
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !337
  call void @__schedule__(i32 63, i32 1064, i32 2, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !337
  %1 = load i32, i32* @count, align 4, !dbg !337
  %2 = icmp eq i8* null, %0, !dbg !337
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !337

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !337
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !337
  br label %entry.split.split, !dbg !337

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !337
  %tobool = icmp ne i32 %1, 0, !dbg !337
  %6 = icmp eq i8* null, %5, !dbg !339
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !339

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 93094544, i32 10, i32 2, i32 1064), !dbg !339
  br label %entry.split.split.split.split, !dbg !339

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !339

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93200368), !dbg !340
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !340
  call void @__schedule__(i32 64, i32 1065, i32 2, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !340
  %8 = load i32, i32* @nowayout, align 4, !dbg !340
  %9 = icmp eq i8* null, %7, !dbg !340
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !340

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !340
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !340
  br label %if.then.split.split, !dbg !340

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !340
  %tobool1 = icmp ne i32 %8, 0, !dbg !340
  %13 = icmp eq i8* null, %12, !dbg !343
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !343

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 93095072, i32 11, i32 2, i32 1065), !dbg !343
  br label %if.then.split.split.split.split, !dbg !343

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !343

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93200448), !dbg !344
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !344
  call void @__schedule__(i32 65, i32 1070, i32 2, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !344
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !344
  %16 = icmp eq i8* null, %14, !dbg !344
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !344

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !344
  br label %if.then2.split.split, !dbg !344

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !344
  %conv = sext i8 %15 to i32, !dbg !344
  %19 = icmp eq i8* null, %18, !dbg !347
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !347

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !347
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !347
  br label %if.then2.split.split.split.split, !dbg !347

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !347
  %cmp = icmp ne i32 %conv, 86, !dbg !347
  %23 = icmp eq i8* null, %22, !dbg !348
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !348

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 93095760, i32 12, i32 2, i32 1070), !dbg !348
  br label %if.then2.split.split.split.split.split.split, !dbg !348

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !348

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93200528), !dbg !349
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !349
  call void @__schedule__(i32 66, i32 1071, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !349
  store i32 0, i32* @expect_close, align 4, !dbg !349
  br label %if.end, !dbg !351

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93200608), !dbg !352
  br label %if.end5, !dbg !352

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93200688), !dbg !353
  br label %if.end6, !dbg !353

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93200768), !dbg !354
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !354
  call void @__schedule__(i32 67, i32 1077, i32 2, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !354
  %25 = load i32, i32* @expect_close, align 4, !dbg !354
  %26 = icmp eq i8* null, %24, !dbg !356
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !356

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !356
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !356
  br label %if.end6.split.split, !dbg !356

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !356
  %cmp7 = icmp ne i32 %25, 42, !dbg !356
  %30 = icmp eq i8* null, %29, !dbg !357
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !357

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 93205504, i32 13, i32 2, i32 1077), !dbg !357
  br label %if.end6.split.split.split.split, !dbg !357

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !357

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 93200848), !dbg !358
  br label %if.end10, !dbg !358

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 93200928)
  br label %if.end10

if.end10:                                         ; preds = %if.else, %if.then9
  call void @_sym_notify_basic_block(i64 93201008), !dbg !360
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !360
  call void @__schedule__(i32 68, i32 1082, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !360
  store i32 0, i32* @expect_close, align 4, !dbg !360
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i1 true), !dbg !361
  call void @__schedule__(i32 69, i32 1084, i32 2, i32 0, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !361
  %32 = load i32, i32* @cnt5, align 4, !dbg !361
  %33 = icmp eq i8* null, %31, !dbg !361
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !361

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !361
  %35 = call i8* @_sym_build_add(i8* %31, i8* %34), !dbg !361
  br label %if.end10.split.split, !dbg !361

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !361
  %inc = add nsw i32 %32, 1, !dbg !361
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i8* %36, i1 true), !dbg !361
  call void @__schedule__(i32 70, i32 1084, i32 2, i32 1, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !361
  store i32 %inc, i32* @cnt5, align 4, !dbg !361
  call void @_sym_write_memory(i64 ptrtoint (i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9) to i64), i64 4, i8* null, i1 true), !dbg !362
  call void @__schedule__(i32 71, i32 1085, i32 2, i32 1, i8* bitcast (i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9) to i8*), i32 4), !dbg !362
  store i32 999, i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9), align 4, !dbg !362
  call void @__schedule__(i32 -1, i32 1087, i32 2, i32 3, i8* null, i32 -1), !dbg !363
  ret void, !dbg !363
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer1() #0 !dbg !364 {
entry:
  call void @_sym_notify_basic_block(i64 93206784), !dbg !365
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !365
  call void @__schedule__(i32 72, i32 1091, i32 3, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !365
  store i32 0, i32* @count, align 4, !dbg !365
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !366
  call void @__schedule__(i32 73, i32 1092, i32 3, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !366
  store i32 0, i32* @expect_close, align 4, !dbg !366
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !367
  call void @__schedule__(i32 74, i32 1094, i32 3, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !367
  %1 = load i32, i32* @count, align 4, !dbg !367
  %2 = icmp eq i8* null, %0, !dbg !367
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !367

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !367
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !367
  br label %entry.split.split, !dbg !367

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !367
  %tobool = icmp ne i32 %1, 0, !dbg !367
  %6 = icmp eq i8* null, %5, !dbg !369
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !369

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 93157504, i32 14, i32 3, i32 1094), !dbg !369
  br label %entry.split.split.split.split, !dbg !369

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !369

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93155168), !dbg !370
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !370
  call void @__schedule__(i32 75, i32 1095, i32 3, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !370
  %8 = load i32, i32* @nowayout, align 4, !dbg !370
  %9 = icmp eq i8* null, %7, !dbg !370
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !370

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !370
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !370
  br label %if.then.split.split, !dbg !370

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !370
  %tobool1 = icmp ne i32 %8, 0, !dbg !370
  %13 = icmp eq i8* null, %12, !dbg !373
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !373

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 93158032, i32 15, i32 3, i32 1095), !dbg !373
  br label %if.then.split.split.split.split, !dbg !373

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !373

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93155248), !dbg !374
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !374
  call void @__schedule__(i32 76, i32 1100, i32 3, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !374
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !374
  %16 = icmp eq i8* null, %14, !dbg !374
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !374

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !374
  br label %if.then2.split.split, !dbg !374

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !374
  %conv = sext i8 %15 to i32, !dbg !374
  %19 = icmp eq i8* null, %18, !dbg !377
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !377

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !377
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !377
  br label %if.then2.split.split.split.split, !dbg !377

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !377
  %cmp = icmp ne i32 %conv, 86, !dbg !377
  %23 = icmp eq i8* null, %22, !dbg !378
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !378

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 93175648, i32 16, i32 3, i32 1100), !dbg !378
  br label %if.then2.split.split.split.split.split.split, !dbg !378

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !378

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93155328), !dbg !379
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !379
  call void @__schedule__(i32 77, i32 1101, i32 3, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !379
  store i32 0, i32* @expect_close, align 4, !dbg !379
  br label %if.end, !dbg !381

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93155408), !dbg !382
  br label %if.end5, !dbg !382

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93155488), !dbg !383
  br label %if.end6, !dbg !383

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93155568), !dbg !384
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !384
  call void @__schedule__(i32 78, i32 1105, i32 3, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !384
  %25 = load i32, i32* @cnt3, align 4, !dbg !384
  %26 = icmp eq i8* null, %24, !dbg !384
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !384

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !384
  %28 = call i8* @_sym_build_add(i8* %24, i8* %27), !dbg !384
  br label %if.end6.split.split, !dbg !384

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !384
  %inc = add nsw i32 %25, 1, !dbg !384
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %29, i1 true), !dbg !384
  call void @__schedule__(i32 79, i32 1105, i32 3, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !384
  store i32 %inc, i32* @cnt3, align 4, !dbg !384
  %30 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i1 true), !dbg !385
  call void @__schedule__(i32 80, i32 1106, i32 3, i32 0, i8* bitcast (i32* @test_global_condition3 to i8*), i32 4), !dbg !385
  %31 = load i32, i32* @test_global_condition3, align 4, !dbg !385
  %32 = icmp eq i8* null, %30, !dbg !387
  br i1 %32, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !387

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  %33 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !387
  %34 = call i8* @_sym_build_equal(i8* %30, i8* %33), !dbg !387
  br label %if.end6.split.split.split.split, !dbg !387

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  %35 = phi i8* [ null, %if.end6.split.split ], [ %34, %if.end6.split.split.split ], !dbg !387
  %cmp7 = icmp eq i32 %31, 1, !dbg !387
  %36 = icmp eq i8* null, %35, !dbg !388
  br i1 %36, label %if.end6.split.split.split.split.split.split, label %if.end6.split.split.split.split.split, !dbg !388

if.end6.split.split.split.split.split:            ; preds = %if.end6.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %35, i1 %cmp7, i64 93177296, i32 17, i32 3, i32 1106), !dbg !388
  br label %if.end6.split.split.split.split.split.split, !dbg !388

if.end6.split.split.split.split.split.split:      ; preds = %if.end6.split.split.split.split.split, %if.end6.split.split.split.split
  br i1 %cmp7, label %if.then9, label %if.end10, !dbg !388

if.then9:                                         ; preds = %if.end6.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93155648), !dbg !389
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i8* null, i1 true), !dbg !389
  call void @__schedule__(i32 81, i32 1106, i32 3, i32 1, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !389
  store i32 153, i32* @test_global_var1, align 4, !dbg !389
  br label %if.end10, !dbg !390

if.end10:                                         ; preds = %if.then9, %if.end6.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93155728), !dbg !391
  %37 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i1 true), !dbg !391
  call void @__schedule__(i32 82, i32 1107, i32 3, i32 0, i8* bitcast (i32* @test_global_condition4 to i8*), i32 4), !dbg !391
  %38 = load i32, i32* @test_global_condition4, align 4, !dbg !391
  %39 = icmp eq i8* null, %37, !dbg !393
  br i1 %39, label %if.end10.split.split, label %if.end10.split, !dbg !393

if.end10.split:                                   ; preds = %if.end10
  %40 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !393
  %41 = call i8* @_sym_build_equal(i8* %37, i8* %40), !dbg !393
  br label %if.end10.split.split, !dbg !393

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %42 = phi i8* [ null, %if.end10 ], [ %41, %if.end10.split ], !dbg !393
  %cmp11 = icmp eq i32 %38, 0, !dbg !393
  %43 = icmp eq i8* null, %42, !dbg !394
  br i1 %43, label %if.end10.split.split.split.split, label %if.end10.split.split.split, !dbg !394

if.end10.split.split.split:                       ; preds = %if.end10.split.split
  call void @_sym_push_path_constraint_schedule(i8* %42, i1 %cmp11, i64 93220384, i32 18, i32 3, i32 1107), !dbg !394
  br label %if.end10.split.split.split.split, !dbg !394

if.end10.split.split.split.split:                 ; preds = %if.end10.split.split.split, %if.end10.split.split
  br i1 %cmp11, label %if.then13, label %if.end14, !dbg !394

if.then13:                                        ; preds = %if.end10.split.split.split.split
  call void @_sym_notify_basic_block(i64 93155808), !dbg !395
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i8* null, i1 true), !dbg !395
  call void @__schedule__(i32 83, i32 1107, i32 3, i32 1, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !395
  store i32 153, i32* @test_global_var2, align 4, !dbg !395
  br label %if.end14, !dbg !396

if.end14:                                         ; preds = %if.then13, %if.end10.split.split.split.split
  call void @_sym_notify_basic_block(i64 93155888), !dbg !397
  call void @__schedule__(i32 -1, i32 1109, i32 3, i32 3, i8* null, i32 -1), !dbg !397
  ret void, !dbg !397
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer2() #0 !dbg !398 {
entry:
  call void @_sym_notify_basic_block(i64 93220912), !dbg !399
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !399
  call void @__schedule__(i32 84, i32 1113, i32 4, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !399
  store i32 0, i32* @count, align 4, !dbg !399
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !400
  call void @__schedule__(i32 85, i32 1114, i32 4, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !400
  store i32 0, i32* @expect_close, align 4, !dbg !400
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !401
  call void @__schedule__(i32 86, i32 1116, i32 4, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !401
  %1 = load i32, i32* @count, align 4, !dbg !401
  %2 = icmp eq i8* null, %0, !dbg !401
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !401

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !401
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !401
  br label %entry.split.split, !dbg !401

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !401
  %tobool = icmp ne i32 %1, 0, !dbg !401
  %6 = icmp eq i8* null, %5, !dbg !403
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !403

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 93224224, i32 19, i32 4, i32 1116), !dbg !403
  br label %entry.split.split.split.split, !dbg !403

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !403

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93222384), !dbg !404
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !404
  call void @__schedule__(i32 87, i32 1117, i32 4, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !404
  %8 = load i32, i32* @nowayout, align 4, !dbg !404
  %9 = icmp eq i8* null, %7, !dbg !404
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !404

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !404
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !404
  br label %if.then.split.split, !dbg !404

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !404
  %tobool1 = icmp ne i32 %8, 0, !dbg !404
  %13 = icmp eq i8* null, %12, !dbg !407
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !407

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 93224752, i32 20, i32 4, i32 1117), !dbg !407
  br label %if.then.split.split.split.split, !dbg !407

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !407

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93222464), !dbg !408
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !408
  call void @__schedule__(i32 88, i32 1122, i32 4, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !408
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !408
  %16 = icmp eq i8* null, %14, !dbg !408
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !408

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !408
  br label %if.then2.split.split, !dbg !408

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !408
  %conv = sext i8 %15 to i32, !dbg !408
  %19 = icmp eq i8* null, %18, !dbg !411
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !411

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !411
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !411
  br label %if.then2.split.split.split.split, !dbg !411

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !411
  %cmp = icmp ne i32 %conv, 86, !dbg !411
  %23 = icmp eq i8* null, %22, !dbg !412
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !412

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 93225440, i32 21, i32 4, i32 1122), !dbg !412
  br label %if.then2.split.split.split.split.split.split, !dbg !412

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !412

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93222544), !dbg !413
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !413
  call void @__schedule__(i32 89, i32 1123, i32 4, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !413
  store i32 0, i32* @expect_close, align 4, !dbg !413
  br label %if.end, !dbg !415

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93222624), !dbg !416
  br label %if.end5, !dbg !416

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93222704), !dbg !417
  br label %if.end6, !dbg !417

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93222784), !dbg !418
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !418
  call void @__schedule__(i32 90, i32 1127, i32 4, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !418
  %25 = load i32, i32* @cnt4, align 4, !dbg !418
  %26 = icmp eq i8* null, %24, !dbg !418
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !418

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !418
  %28 = call i8* @_sym_build_add(i8* %24, i8* %27), !dbg !418
  br label %if.end6.split.split, !dbg !418

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !418
  %inc = add nsw i32 %25, 1, !dbg !418
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %29, i1 true), !dbg !418
  call void @__schedule__(i32 91, i32 1127, i32 4, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !418
  store i32 %inc, i32* @cnt4, align 4, !dbg !418
  call void @__schedule__(i32 -1, i32 1129, i32 4, i32 3, i8* null, i32 -1), !dbg !419
  ret void, !dbg !419
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer3() #0 !dbg !420 {
entry:
  call void @_sym_notify_basic_block(i64 93226736)
  %i = alloca i32, align 4
  %maxnum = alloca i32, align 4
  %mininum = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !421
  call void @__schedule__(i32 92, i32 1133, i32 5, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !421
  store i32 0, i32* @count, align 4, !dbg !421
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !422
  call void @__schedule__(i32 93, i32 1134, i32 5, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !422
  store i32 0, i32* @expect_close, align 4, !dbg !422
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !423
  call void @__schedule__(i32 94, i32 1136, i32 5, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !423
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
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 93231936, i32 22, i32 5, i32 1136), !dbg !425
  br label %entry.split.split.split.split, !dbg !425

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !425

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93227600), !dbg !426
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !426
  call void @__schedule__(i32 95, i32 1137, i32 5, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !426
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
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 93232368, i32 23, i32 5, i32 1137), !dbg !429
  br label %if.then.split.split.split.split, !dbg !429

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !429

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93227680), !dbg !430
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !430
  call void @__schedule__(i32 96, i32 1142, i32 5, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !430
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
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 93233008, i32 24, i32 5, i32 1142), !dbg !434
  br label %if.then2.split.split.split.split.split.split, !dbg !434

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !434

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93227760), !dbg !435
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !435
  call void @__schedule__(i32 97, i32 1143, i32 5, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !435
  store i32 0, i32* @expect_close, align 4, !dbg !435
  br label %if.end, !dbg !437

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93227840), !dbg !438
  br label %if.end5, !dbg !438

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93227920), !dbg !439
  br label %if.end6, !dbg !439

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93228000), !dbg !440
  %24 = ptrtoint i32* %i to i64, !dbg !440
  call void @_sym_write_memory(i64 %24, i64 4, i8* null, i1 true), !dbg !440
  %25 = bitcast i32* %i to i8*, !dbg !440
  call void @__schedule__(i32 98, i32 1147, i32 5, i32 1, i8* %25, i32 4), !dbg !440
  store i32 0, i32* %i, align 4, !dbg !440
  %26 = ptrtoint i32* %i to i64, !dbg !441
  call void @_sym_write_memory(i64 %26, i64 4, i8* null, i1 true), !dbg !441
  %27 = bitcast i32* %i to i8*, !dbg !441
  call void @__schedule__(i32 99, i32 1149, i32 5, i32 1, i8* %27, i32 4), !dbg !441
  store i32 0, i32* %i, align 4, !dbg !441
  br label %for.cond, !dbg !443

for.cond:                                         ; preds = %for.inc.split.split, %if.end6
  call void @_sym_notify_basic_block(i64 93228080), !dbg !444
  %28 = ptrtoint i32* %i to i64, !dbg !444
  %29 = call i8* @_sym_read_memory(i64 %28, i64 4, i1 true), !dbg !444
  %30 = bitcast i32* %i to i8*, !dbg !444
  call void @__schedule__(i32 100, i32 1149, i32 5, i32 0, i8* %30, i32 4), !dbg !444
  %31 = load i32, i32* %i, align 4, !dbg !444
  %32 = icmp eq i8* null, %29, !dbg !446
  br i1 %32, label %for.cond.split.split, label %for.cond.split, !dbg !446

for.cond.split:                                   ; preds = %for.cond
  %33 = call i8* @_sym_build_integer(i64 10, i8 32), !dbg !446
  %34 = call i8* @_sym_build_signed_less_than(i8* %29, i8* %33), !dbg !446
  br label %for.cond.split.split, !dbg !446

for.cond.split.split:                             ; preds = %for.cond.split, %for.cond
  %35 = phi i8* [ null, %for.cond ], [ %34, %for.cond.split ], !dbg !446
  %cmp7 = icmp slt i32 %31, 10, !dbg !446
  %36 = icmp eq i8* null, %35, !dbg !447
  br i1 %36, label %for.cond.split.split.split.split, label %for.cond.split.split.split, !dbg !447

for.cond.split.split.split:                       ; preds = %for.cond.split.split
  call void @_sym_push_path_constraint_schedule(i8* %35, i1 %cmp7, i64 93235184, i32 25, i32 5, i32 1149), !dbg !447
  br label %for.cond.split.split.split.split, !dbg !447

for.cond.split.split.split.split:                 ; preds = %for.cond.split.split.split, %for.cond.split.split
  br i1 %cmp7, label %for.body, label %for.end, !dbg !447

for.body:                                         ; preds = %for.cond.split.split.split.split
  call void @_sym_notify_basic_block(i64 93228160), !dbg !448
  %37 = ptrtoint i32* %i to i64, !dbg !448
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !448
  %39 = bitcast i32* %i to i8*, !dbg !448
  call void @__schedule__(i32 101, i32 1150, i32 5, i32 0, i8* %39, i32 4), !dbg !448
  %40 = load i32, i32* %i, align 4, !dbg !448
  %41 = icmp eq i8* null, %38, !dbg !451
  br i1 %41, label %for.body.split.split, label %for.body.split, !dbg !451

for.body.split:                                   ; preds = %for.body
  %42 = call i8* @_sym_build_integer(i64 9, i8 32), !dbg !451
  %43 = call i8* @_sym_build_equal(i8* %38, i8* %42), !dbg !451
  br label %for.body.split.split, !dbg !451

for.body.split.split:                             ; preds = %for.body.split, %for.body
  %44 = phi i8* [ null, %for.body ], [ %43, %for.body.split ], !dbg !451
  %cmp9 = icmp eq i32 %40, 9, !dbg !451
  %45 = icmp eq i8* null, %44, !dbg !452
  br i1 %45, label %for.body.split.split.split.split, label %for.body.split.split.split, !dbg !452

for.body.split.split.split:                       ; preds = %for.body.split.split
  call void @_sym_push_path_constraint_schedule(i8* %44, i1 %cmp9, i64 93235712, i32 26, i32 5, i32 1150), !dbg !452
  br label %for.body.split.split.split.split, !dbg !452

for.body.split.split.split.split:                 ; preds = %for.body.split.split.split, %for.body.split.split
  br i1 %cmp9, label %if.then11, label %if.end12, !dbg !452

if.then11:                                        ; preds = %for.body.split.split.split.split
  call void @_sym_notify_basic_block(i64 93228240), !dbg !453
  call void @_sym_write_memory(i64 ptrtoint (i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9) to i64), i64 4, i8* null, i1 true), !dbg !453
  call void @__schedule__(i32 102, i32 1150, i32 5, i32 1, i8* bitcast (i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9) to i8*), i32 4), !dbg !453
  store i32 1, i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9), align 4, !dbg !453
  br label %if.end12, !dbg !454

if.end12:                                         ; preds = %if.then11, %for.body.split.split.split.split
  call void @_sym_notify_basic_block(i64 93228320), !dbg !455
  %46 = ptrtoint i32* %i to i64, !dbg !455
  %47 = call i8* @_sym_read_memory(i64 %46, i64 4, i1 true), !dbg !455
  %48 = bitcast i32* %i to i8*, !dbg !455
  call void @__schedule__(i32 103, i32 1151, i32 5, i32 0, i8* %48, i32 4), !dbg !455
  %49 = load i32, i32* %i, align 4, !dbg !455
  %50 = icmp eq i8* null, %47, !dbg !457
  br i1 %50, label %if.end12.split.split, label %if.end12.split, !dbg !457

if.end12.split:                                   ; preds = %if.end12
  %51 = call i8* @_sym_build_integer(i64 11, i8 32), !dbg !457
  %52 = call i8* @_sym_build_equal(i8* %47, i8* %51), !dbg !457
  br label %if.end12.split.split, !dbg !457

if.end12.split.split:                             ; preds = %if.end12.split, %if.end12
  %53 = phi i8* [ null, %if.end12 ], [ %52, %if.end12.split ], !dbg !457
  %cmp13 = icmp eq i32 %49, 11, !dbg !457
  %54 = icmp eq i8* null, %53, !dbg !458
  br i1 %54, label %if.end12.split.split.split.split, label %if.end12.split.split.split, !dbg !458

if.end12.split.split.split:                       ; preds = %if.end12.split.split
  call void @_sym_push_path_constraint_schedule(i8* %53, i1 %cmp13, i64 93236640, i32 27, i32 5, i32 1151), !dbg !458
  br label %if.end12.split.split.split.split, !dbg !458

if.end12.split.split.split.split:                 ; preds = %if.end12.split.split.split, %if.end12.split.split
  br i1 %cmp13, label %if.then15, label %if.end16, !dbg !458

if.then15:                                        ; preds = %if.end12.split.split.split.split
  call void @_sym_notify_basic_block(i64 93228400), !dbg !459
  call void @_sym_write_memory(i64 ptrtoint (i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9) to i64), i64 4, i8* null, i1 true), !dbg !459
  call void @__schedule__(i32 104, i32 1151, i32 5, i32 1, i8* bitcast (i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9) to i8*), i32 4), !dbg !459
  store i32 1, i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9), align 4, !dbg !459
  br label %if.end16, !dbg !460

if.end16:                                         ; preds = %if.then15, %if.end12.split.split.split.split
  call void @_sym_notify_basic_block(i64 93228480), !dbg !461
  br label %for.inc, !dbg !461

for.inc:                                          ; preds = %if.end16
  call void @_sym_notify_basic_block(i64 93228560), !dbg !462
  %55 = ptrtoint i32* %i to i64, !dbg !462
  %56 = call i8* @_sym_read_memory(i64 %55, i64 4, i1 true), !dbg !462
  %57 = bitcast i32* %i to i8*, !dbg !462
  call void @__schedule__(i32 105, i32 1149, i32 5, i32 0, i8* %57, i32 4), !dbg !462
  %58 = load i32, i32* %i, align 4, !dbg !462
  %59 = icmp eq i8* null, %56, !dbg !462
  br i1 %59, label %for.inc.split.split, label %for.inc.split, !dbg !462

for.inc.split:                                    ; preds = %for.inc
  %60 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !462
  %61 = call i8* @_sym_build_add(i8* %56, i8* %60), !dbg !462
  br label %for.inc.split.split, !dbg !462

for.inc.split.split:                              ; preds = %for.inc.split, %for.inc
  %62 = phi i8* [ null, %for.inc ], [ %61, %for.inc.split ], !dbg !462
  %inc = add nsw i32 %58, 1, !dbg !462
  %63 = ptrtoint i32* %i to i64, !dbg !462
  call void @_sym_write_memory(i64 %63, i64 4, i8* %62, i1 true), !dbg !462
  %64 = bitcast i32* %i to i8*, !dbg !462
  call void @__schedule__(i32 106, i32 1149, i32 5, i32 1, i8* %64, i32 4), !dbg !462
  store i32 %inc, i32* %i, align 4, !dbg !462
  br label %for.cond, !dbg !463, !llvm.loop !464

for.end:                                          ; preds = %for.cond.split.split.split.split
  call void @_sym_notify_basic_block(i64 93228640), !dbg !466
  %65 = call i8* @_sym_read_memory(i64 ptrtoint (i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9) to i64), i64 4, i1 true), !dbg !466
  call void @__schedule__(i32 107, i32 1153, i32 5, i32 0, i8* bitcast (i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9) to i8*), i32 4), !dbg !466
  %66 = load i32, i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 9), align 4, !dbg !466
  %67 = icmp eq i8* null, %65, !dbg !467
  br i1 %67, label %for.end.split.split, label %for.end.split, !dbg !467

for.end.split:                                    ; preds = %for.end
  %68 = call i8* @_sym_build_integer(i64 10, i8 32), !dbg !467
  %69 = call i8* @_sym_build_sub(i8* %65, i8* %68), !dbg !467
  br label %for.end.split.split, !dbg !467

for.end.split.split:                              ; preds = %for.end.split, %for.end
  %70 = phi i8* [ null, %for.end ], [ %69, %for.end.split ], !dbg !467
  %sub = sub nsw i32 %66, 10, !dbg !467
  %71 = ptrtoint i32* %mininum to i64, !dbg !468
  call void @_sym_write_memory(i64 %71, i64 4, i8* %70, i1 true), !dbg !468
  %72 = bitcast i32* %mininum to i8*, !dbg !468
  call void @__schedule__(i32 108, i32 1153, i32 5, i32 1, i8* %72, i32 4), !dbg !468
  store i32 %sub, i32* %mininum, align 4, !dbg !468
  %73 = call i8* @_sym_read_memory(i64 ptrtoint ([10 x i32]* @test_global_array to i64), i64 4, i1 true), !dbg !469
  call void @__schedule__(i32 109, i32 1154, i32 5, i32 0, i8* bitcast ([10 x i32]* @test_global_array to i8*), i32 4), !dbg !469
  %74 = load i32, i32* getelementptr inbounds ([10 x i32], [10 x i32]* @test_global_array, i64 0, i64 0), align 16, !dbg !469
  %75 = icmp eq i8* null, %73, !dbg !470
  br i1 %75, label %for.end.split.split.split.split, label %for.end.split.split.split, !dbg !470

for.end.split.split.split:                        ; preds = %for.end.split.split
  %76 = call i8* @_sym_build_integer(i64 10, i8 32), !dbg !470
  %77 = call i8* @_sym_build_add(i8* %73, i8* %76), !dbg !470
  br label %for.end.split.split.split.split, !dbg !470

for.end.split.split.split.split:                  ; preds = %for.end.split.split.split, %for.end.split.split
  %78 = phi i8* [ null, %for.end.split.split ], [ %77, %for.end.split.split.split ], !dbg !470
  %add = add nsw i32 %74, 10, !dbg !470
  %79 = ptrtoint i32* %maxnum to i64, !dbg !471
  call void @_sym_write_memory(i64 %79, i64 4, i8* %78, i1 true), !dbg !471
  %80 = bitcast i32* %maxnum to i8*, !dbg !471
  call void @__schedule__(i32 110, i32 1154, i32 5, i32 1, i8* %80, i32 4), !dbg !471
  store i32 %add, i32* %maxnum, align 4, !dbg !471
  %81 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt6 to i64), i64 4, i1 true), !dbg !472
  call void @__schedule__(i32 111, i32 1155, i32 5, i32 0, i8* bitcast (i32* @cnt6 to i8*), i32 4), !dbg !472
  %82 = load i32, i32* @cnt6, align 4, !dbg !472
  %83 = icmp eq i8* null, %81, !dbg !472
  br i1 %83, label %for.end.split.split.split.split.split.split, label %for.end.split.split.split.split.split, !dbg !472

for.end.split.split.split.split.split:            ; preds = %for.end.split.split.split.split
  %84 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !472
  %85 = call i8* @_sym_build_add(i8* %81, i8* %84), !dbg !472
  br label %for.end.split.split.split.split.split.split, !dbg !472

for.end.split.split.split.split.split.split:      ; preds = %for.end.split.split.split.split.split, %for.end.split.split.split.split
  %86 = phi i8* [ null, %for.end.split.split.split.split ], [ %85, %for.end.split.split.split.split.split ], !dbg !472
  %inc17 = add nsw i32 %82, 1, !dbg !472
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt6 to i64), i64 4, i8* %86, i1 true), !dbg !472
  call void @__schedule__(i32 112, i32 1155, i32 5, i32 1, i8* bitcast (i32* @cnt6 to i8*), i32 4), !dbg !472
  store i32 %inc17, i32* @cnt6, align 4, !dbg !472
  call void @__schedule__(i32 -1, i32 1157, i32 5, i32 3, i8* null, i32 -1), !dbg !473
  ret void, !dbg !473
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !474 {
entry:
  call void @_sym_notify_basic_block(i64 93204000), !dbg !475
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !475
  store i32 0, i32* @count, align 4, !dbg !475
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !476
  store i32 0, i32* @expect_close, align 4, !dbg !476
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i8* null, i1 true), !dbg !477
  store i32 1, i32* @test_global_condition1, align 4, !dbg !477
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i8* null, i1 true), !dbg !478
  store i32 1, i32* @test_global_condition2, align 4, !dbg !478
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i8* null, i1 true), !dbg !479
  store i32 1, i32* @test_global_condition3, align 4, !dbg !479
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i8* null, i1 true), !dbg !480
  store i32 1, i32* @test_global_condition4, align 4, !dbg !480
  ret void, !dbg !481
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !482 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 0, i32* @count, align 4, !dbg !485
  store i32 0, i32* @expect_close, align 4, !dbg !486
  store i32 1, i32* @test_global_condition1, align 4, !dbg !487
  store i32 1, i32* @test_global_condition2, align 4, !dbg !488
  store i32 1, i32* @test_global_condition3, align 4, !dbg !489
  store i32 1, i32* @test_global_condition4, align 4, !dbg !490
  ret i32 0, !dbg !491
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
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt5, align 4
  store [10 x i32] zeroinitializer, [10 x i32]* @test_global_array, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @test_global_condition3, align 4
  store i32 0, i32* @test_global_condition4, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @cnt6, align 4
  store i64 0, i64* @jiffies, align 8
  store i32 0, i32* @dev_count, align 4
  store i32 0, i32* @io, align 4
  store i32 0, i32* @irq, align 4
  store i32 0, i32* @buf, align 4
  store i32 0, i32* @test_global_var3, align 4
  ret void
}

declare void @__dd4av_assert_fail__(i32, i32)

declare void @__schedule__(i32, i32, i32, i32, i8*, i32)

attributes #0 = { noinline nounwind optnone uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { argmemonly nofree nosync nounwind willreturn }
attributes #3 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!68, !69, !70}
!llvm.ident = !{!71}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "heartbeat", scope: !2, file: !3, line: 225, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !7, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "wdt_pci_2.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AV_NI/wdt_pci_2")
!4 = !{}
!5 = !{!6}
!6 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!7 = !{!0, !8, !11, !13, !15, !18, !20, !23, !25, !27, !29, !31, !33, !35, !37, !39, !41, !43, !45, !47, !49, !54, !56, !58, !60, !62, !64, !66}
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
!44 = distinct !DIGlobalVariable(name: "cnt6", scope: !2, file: !3, line: 970, type: !10, isLocal: false, isDefinition: true)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "count", scope: !2, file: !3, line: 971, type: !10, isLocal: false, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "buf", scope: !2, file: !3, line: 972, type: !10, isLocal: false, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "test_global_array", scope: !2, file: !3, line: 975, type: !51, isLocal: false, isDefinition: true)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 320, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 10)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "test_global_var1", scope: !2, file: !3, line: 976, type: !10, isLocal: false, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(name: "test_global_var2", scope: !2, file: !3, line: 977, type: !10, isLocal: false, isDefinition: true)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(name: "test_global_var3", scope: !2, file: !3, line: 978, type: !10, isLocal: false, isDefinition: true)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(name: "test_global_condition1", scope: !2, file: !3, line: 979, type: !10, isLocal: false, isDefinition: true)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "test_global_condition2", scope: !2, file: !3, line: 980, type: !10, isLocal: false, isDefinition: true)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(name: "test_global_condition3", scope: !2, file: !3, line: 981, type: !10, isLocal: false, isDefinition: true)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "test_global_condition4", scope: !2, file: !3, line: 982, type: !10, isLocal: false, isDefinition: true)
!68 = !{i32 7, !"Dwarf Version", i32 4}
!69 = !{i32 2, !"Debug Info Version", i32 3}
!70 = !{i32 1, !"wchar_size", i32 4}
!71 = !{!"clang version 12.0.1"}
!72 = distinct !DISubprogram(name: "spin_lock", scope: !3, file: !3, line: 145, type: !73, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!73 = !DISubroutineType(types: !74)
!74 = !{null, !10}
!75 = !DILocalVariable(name: "l", arg: 1, scope: !72, file: !3, line: 145, type: !10)
!76 = !DILocation(line: 145, column: 20, scope: !72)
!77 = !DILocation(line: 146, column: 3, scope: !72)
!78 = !DILocation(line: 147, column: 5, scope: !79)
!79 = distinct !DILexicalBlock(scope: !72, file: !3, line: 146, column: 6)
!80 = !DILocation(line: 147, column: 12, scope: !79)
!81 = distinct !{!81, !78, !82, !83}
!82 = !DILocation(line: 149, column: 5, scope: !79)
!83 = !{!"llvm.loop.mustprogress"}
!84 = !DILocation(line: 150, column: 3, scope: !79)
!85 = !DILocation(line: 151, column: 1, scope: !72)
!86 = distinct !DISubprogram(name: "spin_unlock", scope: !3, file: !3, line: 152, type: !73, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!87 = !DILocalVariable(name: "l", arg: 1, scope: !86, file: !3, line: 152, type: !10)
!88 = !DILocation(line: 152, column: 22, scope: !86)
!89 = !DILocation(line: 153, column: 3, scope: !86)
!90 = !DILocation(line: 154, column: 7, scope: !91)
!91 = distinct !DILexicalBlock(scope: !86, file: !3, line: 153, column: 6)
!92 = !DILocation(line: 155, column: 3, scope: !91)
!93 = !DILocation(line: 156, column: 1, scope: !86)
!94 = distinct !DISubprogram(name: "outb", scope: !3, file: !3, line: 158, type: !95, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!95 = !DISubroutineType(types: !96)
!96 = !{null, !10, !10}
!97 = !DILocalVariable(name: "v", arg: 1, scope: !94, file: !3, line: 158, type: !10)
!98 = !DILocation(line: 158, column: 15, scope: !94)
!99 = !DILocalVariable(name: "l", arg: 2, scope: !94, file: !3, line: 158, type: !10)
!100 = !DILocation(line: 158, column: 22, scope: !94)
!101 = !DILocation(line: 159, column: 3, scope: !94)
!102 = !DILocation(line: 160, column: 9, scope: !103)
!103 = distinct !DILexicalBlock(scope: !94, file: !3, line: 159, column: 6)
!104 = !DILocation(line: 160, column: 7, scope: !103)
!105 = !DILocation(line: 161, column: 3, scope: !103)
!106 = !DILocation(line: 162, column: 1, scope: !94)
!107 = distinct !DISubprogram(name: "udelay", scope: !3, file: !3, line: 168, type: !73, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!108 = !DILocalVariable(name: "t", arg: 1, scope: !107, file: !3, line: 168, type: !10)
!109 = !DILocation(line: 168, column: 17, scope: !107)
!110 = !DILocation(line: 169, column: 3, scope: !107)
!111 = !DILocation(line: 170, column: 3, scope: !112)
!112 = distinct !DILexicalBlock(scope: !107, file: !3, line: 169, column: 6)
!113 = !DILocation(line: 171, column: 1, scope: !107)
!114 = distinct !DISubprogram(name: "clear_bit", scope: !3, file: !3, line: 175, type: !95, scopeLine: 175, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!115 = !DILocalVariable(name: "unused", arg: 1, scope: !114, file: !3, line: 175, type: !10)
!116 = !DILocation(line: 175, column: 20, scope: !114)
!117 = !DILocalVariable(name: "v", arg: 2, scope: !114, file: !3, line: 175, type: !10)
!118 = !DILocation(line: 175, column: 32, scope: !114)
!119 = !DILocation(line: 176, column: 3, scope: !114)
!120 = !DILocation(line: 177, column: 7, scope: !121)
!121 = distinct !DILexicalBlock(scope: !114, file: !3, line: 176, column: 6)
!122 = !DILocation(line: 178, column: 3, scope: !121)
!123 = !DILocation(line: 179, column: 1, scope: !114)
!124 = distinct !DISubprogram(name: "up", scope: !3, file: !3, line: 183, type: !73, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!125 = !DILocalVariable(name: "a", arg: 1, scope: !124, file: !3, line: 183, type: !10)
!126 = !DILocation(line: 183, column: 13, scope: !124)
!127 = !DILocation(line: 184, column: 3, scope: !124)
!128 = !DILocation(line: 185, column: 5, scope: !129)
!129 = distinct !DILexicalBlock(scope: !124, file: !3, line: 184, column: 6)
!130 = !DILocation(line: 186, column: 2, scope: !129)
!131 = !DILocation(line: 187, column: 1, scope: !124)
!132 = distinct !DISubprogram(name: "wdt_ctr_mode", scope: !3, file: !3, line: 256, type: !95, scopeLine: 256, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!133 = !DILocalVariable(name: "ctr", arg: 1, scope: !132, file: !3, line: 256, type: !10)
!134 = !DILocation(line: 256, column: 23, scope: !132)
!135 = !DILocalVariable(name: "mode", arg: 2, scope: !132, file: !3, line: 256, type: !10)
!136 = !DILocation(line: 256, column: 32, scope: !132)
!137 = !DILocation(line: 257, column: 3, scope: !132)
!138 = !DILocation(line: 258, column: 5, scope: !139)
!139 = distinct !DILexicalBlock(scope: !132, file: !3, line: 257, column: 6)
!140 = !DILocation(line: 258, column: 9, scope: !139)
!141 = !DILocation(line: 258, column: 13, scope: !139)
!142 = !DILocation(line: 258, column: 17, scope: !139)
!143 = !DILocation(line: 258, column: 21, scope: !139)
!144 = !DILocation(line: 258, column: 25, scope: !139)
!145 = !DILocation(line: 258, column: 29, scope: !139)
!146 = !DILocation(line: 259, column: 5, scope: !139)
!147 = !DILocation(line: 260, column: 3, scope: !139)
!148 = !DILocation(line: 261, column: 1, scope: !132)
!149 = distinct !DISubprogram(name: "wdt_ctr_load", scope: !3, file: !3, line: 269, type: !95, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!150 = !DILocalVariable(name: "ctr", arg: 1, scope: !149, file: !3, line: 269, type: !10)
!151 = !DILocation(line: 269, column: 23, scope: !149)
!152 = !DILocalVariable(name: "val", arg: 2, scope: !149, file: !3, line: 269, type: !10)
!153 = !DILocation(line: 269, column: 32, scope: !149)
!154 = !DILocation(line: 270, column: 3, scope: !149)
!155 = !DILocation(line: 272, column: 3, scope: !156)
!156 = distinct !DILexicalBlock(scope: !149, file: !3, line: 270, column: 6)
!157 = !DILocation(line: 273, column: 1, scope: !149)
!158 = distinct !DISubprogram(name: "wdtpci_stop", scope: !3, file: !3, line: 331, type: !159, scopeLine: 331, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!159 = !DISubroutineType(types: !160)
!160 = !{null}
!161 = !DILocation(line: 332, column: 3, scope: !158)
!162 = !DILocation(line: 333, column: 14, scope: !163)
!163 = distinct !DILexicalBlock(scope: !158, file: !3, line: 332, column: 6)
!164 = !DILocation(line: 333, column: 4, scope: !163)
!165 = !DILocation(line: 335, column: 11, scope: !163)
!166 = !DILocation(line: 336, column: 5, scope: !163)
!167 = !DILocation(line: 337, column: 16, scope: !163)
!168 = !DILocation(line: 337, column: 4, scope: !163)
!169 = !DILocation(line: 338, column: 3, scope: !163)
!170 = !DILocation(line: 339, column: 1, scope: !158)
!171 = distinct !DISubprogram(name: "wdtpci_ping", scope: !3, file: !3, line: 361, type: !159, scopeLine: 361, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!172 = !DILocation(line: 362, column: 3, scope: !171)
!173 = !DILocation(line: 363, column: 14, scope: !174)
!174 = distinct !DILexicalBlock(scope: !171, file: !3, line: 362, column: 6)
!175 = !DILocation(line: 363, column: 4, scope: !174)
!176 = !DILocation(line: 364, column: 11, scope: !174)
!177 = !DILocation(line: 365, column: 5, scope: !174)
!178 = !DILocation(line: 366, column: 20, scope: !174)
!179 = !DILocation(line: 366, column: 5, scope: !174)
!180 = !DILocation(line: 367, column: 5, scope: !174)
!181 = !DILocation(line: 368, column: 16, scope: !174)
!182 = !DILocation(line: 368, column: 4, scope: !174)
!183 = !DILocation(line: 369, column: 3, scope: !174)
!184 = !DILocation(line: 370, column: 1, scope: !171)
!185 = distinct !DISubprogram(name: "wdtpci_write", scope: !3, file: !3, line: 529, type: !73, scopeLine: 529, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!186 = !DILocalVariable(name: "count", arg: 1, scope: !185, file: !3, line: 529, type: !10)
!187 = !DILocation(line: 529, column: 23, scope: !185)
!188 = !DILocation(line: 530, column: 3, scope: !185)
!189 = !DILocation(line: 531, column: 9, scope: !190)
!190 = distinct !DILexicalBlock(scope: !191, file: !3, line: 531, column: 9)
!191 = distinct !DILexicalBlock(scope: !185, file: !3, line: 530, column: 6)
!192 = !DILocation(line: 531, column: 9, scope: !191)
!193 = !DILocation(line: 532, column: 12, scope: !194)
!194 = distinct !DILexicalBlock(scope: !195, file: !3, line: 532, column: 11)
!195 = distinct !DILexicalBlock(scope: !190, file: !3, line: 531, column: 16)
!196 = !DILocation(line: 532, column: 11, scope: !195)
!197 = !DILocation(line: 535, column: 22, scope: !198)
!198 = distinct !DILexicalBlock(scope: !194, file: !3, line: 532, column: 22)
!199 = !DILocation(line: 537, column: 13, scope: !200)
!200 = distinct !DILexicalBlock(scope: !198, file: !3, line: 537, column: 13)
!201 = !DILocation(line: 537, column: 30, scope: !200)
!202 = !DILocation(line: 537, column: 13, scope: !198)
!203 = !DILocation(line: 538, column: 24, scope: !204)
!204 = distinct !DILexicalBlock(scope: !200, file: !3, line: 537, column: 38)
!205 = !DILocation(line: 539, column: 9, scope: !204)
!206 = !DILocation(line: 540, column: 7, scope: !198)
!207 = !DILocation(line: 541, column: 5, scope: !195)
!208 = !DILocation(line: 542, column: 3, scope: !191)
!209 = !DILocation(line: 543, column: 1, scope: !185)
!210 = distinct !DISubprogram(name: "wdtpci_release", scope: !3, file: !3, line: 664, type: !159, scopeLine: 664, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!211 = !DILocation(line: 665, column: 3, scope: !210)
!212 = !DILocation(line: 666, column: 9, scope: !213)
!213 = distinct !DILexicalBlock(scope: !214, file: !3, line: 666, column: 9)
!214 = distinct !DILexicalBlock(scope: !210, file: !3, line: 665, column: 6)
!215 = !DILocation(line: 666, column: 22, scope: !213)
!216 = !DILocation(line: 666, column: 9, scope: !214)
!217 = !DILocation(line: 668, column: 5, scope: !218)
!218 = distinct !DILexicalBlock(scope: !213, file: !3, line: 666, column: 29)
!219 = !DILocation(line: 670, column: 7, scope: !220)
!220 = distinct !DILexicalBlock(scope: !213, file: !3, line: 668, column: 12)
!221 = !DILocation(line: 672, column: 18, scope: !214)
!222 = !DILocation(line: 673, column: 8, scope: !214)
!223 = !DILocation(line: 673, column: 5, scope: !214)
!224 = !DILocation(line: 674, column: 3, scope: !214)
!225 = !DILocation(line: 675, column: 1, scope: !210)
!226 = distinct !DISubprogram(name: "JudgeCondi", scope: !3, file: !3, line: 986, type: !159, scopeLine: 986, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!227 = !DILocalVariable(name: "reader1", scope: !226, file: !3, line: 987, type: !10)
!228 = !DILocation(line: 987, column: 7, scope: !226)
!229 = !DILocalVariable(name: "reader2", scope: !226, file: !3, line: 987, type: !10)
!230 = !DILocation(line: 987, column: 16, scope: !226)
!231 = !DILocalVariable(name: "reader3", scope: !226, file: !3, line: 988, type: !10)
!232 = !DILocation(line: 988, column: 7, scope: !226)
!233 = !DILocalVariable(name: "reader4", scope: !226, file: !3, line: 988, type: !10)
!234 = !DILocation(line: 988, column: 16, scope: !226)
!235 = !DILocation(line: 990, column: 7, scope: !236)
!236 = distinct !DILexicalBlock(scope: !226, file: !3, line: 990, column: 7)
!237 = !DILocation(line: 990, column: 30, scope: !236)
!238 = !DILocation(line: 990, column: 7, scope: !226)
!239 = !DILocation(line: 990, column: 46, scope: !236)
!240 = !DILocation(line: 990, column: 44, scope: !236)
!241 = !DILocation(line: 990, column: 36, scope: !236)
!242 = !DILocation(line: 991, column: 7, scope: !243)
!243 = distinct !DILexicalBlock(scope: !226, file: !3, line: 991, column: 7)
!244 = !DILocation(line: 991, column: 30, scope: !243)
!245 = !DILocation(line: 991, column: 7, scope: !226)
!246 = !DILocation(line: 991, column: 46, scope: !243)
!247 = !DILocation(line: 991, column: 44, scope: !243)
!248 = !DILocation(line: 991, column: 36, scope: !243)
!249 = !DILocation(line: 993, column: 13, scope: !226)
!250 = !DILocation(line: 993, column: 11, scope: !226)
!251 = !DILocation(line: 994, column: 13, scope: !226)
!252 = !DILocation(line: 994, column: 11, scope: !226)
!253 = !DILocation(line: 995, column: 1, scope: !226)
!254 = distinct !DISubprogram(name: "closer1", scope: !3, file: !3, line: 997, type: !159, scopeLine: 997, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!255 = !DILocation(line: 999, column: 26, scope: !254)
!256 = !DILocation(line: 1000, column: 22, scope: !254)
!257 = !DILocation(line: 1001, column: 15, scope: !254)
!258 = !DILocation(line: 1003, column: 13, scope: !259)
!259 = distinct !DILexicalBlock(scope: !254, file: !3, line: 1003, column: 13)
!260 = !DILocation(line: 1003, column: 13, scope: !254)
!261 = !DILocation(line: 1004, column: 18, scope: !262)
!262 = distinct !DILexicalBlock(scope: !263, file: !3, line: 1004, column: 17)
!263 = distinct !DILexicalBlock(scope: !259, file: !3, line: 1003, column: 20)
!264 = !DILocation(line: 1004, column: 17, scope: !263)
!265 = !DILocation(line: 1009, column: 21, scope: !266)
!266 = distinct !DILexicalBlock(scope: !267, file: !3, line: 1009, column: 21)
!267 = distinct !DILexicalBlock(scope: !262, file: !3, line: 1004, column: 28)
!268 = !DILocation(line: 1009, column: 38, scope: !266)
!269 = !DILocation(line: 1009, column: 21, scope: !267)
!270 = !DILocation(line: 1010, column: 34, scope: !271)
!271 = distinct !DILexicalBlock(scope: !266, file: !3, line: 1009, column: 46)
!272 = !DILocation(line: 1011, column: 17, scope: !271)
!273 = !DILocation(line: 1012, column: 13, scope: !267)
!274 = !DILocation(line: 987, column: 7, scope: !226, inlinedAt: !275)
!275 = distinct !DILocation(line: 1013, column: 3, scope: !263)
!276 = !DILocation(line: 990, column: 7, scope: !236, inlinedAt: !275)
!277 = !DILocation(line: 990, column: 30, scope: !236, inlinedAt: !275)
!278 = !DILocation(line: 990, column: 7, scope: !226, inlinedAt: !275)
!279 = !DILocation(line: 990, column: 46, scope: !236, inlinedAt: !275)
!280 = !DILocation(line: 990, column: 44, scope: !236, inlinedAt: !275)
!281 = !DILocation(line: 990, column: 36, scope: !236, inlinedAt: !275)
!282 = !DILocation(line: 991, column: 7, scope: !243, inlinedAt: !275)
!283 = !DILocation(line: 991, column: 30, scope: !243, inlinedAt: !275)
!284 = !DILocation(line: 991, column: 7, scope: !226, inlinedAt: !275)
!285 = !DILocation(line: 991, column: 46, scope: !243, inlinedAt: !275)
!286 = !DILocation(line: 991, column: 44, scope: !243, inlinedAt: !275)
!287 = !DILocation(line: 991, column: 36, scope: !243, inlinedAt: !275)
!288 = !DILocation(line: 993, column: 13, scope: !226, inlinedAt: !275)
!289 = !DILocation(line: 993, column: 11, scope: !226, inlinedAt: !275)
!290 = !DILocation(line: 994, column: 13, scope: !226, inlinedAt: !275)
!291 = !DILocation(line: 994, column: 11, scope: !226, inlinedAt: !275)
!292 = !DILocation(line: 995, column: 1, scope: !226, inlinedAt: !275)
!293 = !DILocation(line: 1014, column: 9, scope: !263)
!294 = !DILocation(line: 1017, column: 13, scope: !295)
!295 = distinct !DILexicalBlock(scope: !254, file: !3, line: 1017, column: 13)
!296 = !DILocation(line: 1017, column: 26, scope: !295)
!297 = !DILocation(line: 1017, column: 13, scope: !254)
!298 = !DILocation(line: 1019, column: 9, scope: !299)
!299 = distinct !DILexicalBlock(scope: !295, file: !3, line: 1017, column: 33)
!300 = !DILocation(line: 1022, column: 22, scope: !254)
!301 = !DILocation(line: 1024, column: 13, scope: !254)
!302 = !DILocation(line: 1026, column: 1, scope: !254)
!303 = distinct !DISubprogram(name: "closer2", scope: !3, file: !3, line: 1028, type: !159, scopeLine: 1028, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!304 = !DILocation(line: 1030, column: 26, scope: !303)
!305 = !DILocation(line: 1031, column: 22, scope: !303)
!306 = !DILocation(line: 1032, column: 15, scope: !303)
!307 = !DILocation(line: 1034, column: 13, scope: !308)
!308 = distinct !DILexicalBlock(scope: !303, file: !3, line: 1034, column: 13)
!309 = !DILocation(line: 1034, column: 13, scope: !303)
!310 = !DILocation(line: 1035, column: 18, scope: !311)
!311 = distinct !DILexicalBlock(scope: !312, file: !3, line: 1035, column: 17)
!312 = distinct !DILexicalBlock(scope: !308, file: !3, line: 1034, column: 20)
!313 = !DILocation(line: 1035, column: 17, scope: !312)
!314 = !DILocation(line: 1040, column: 21, scope: !315)
!315 = distinct !DILexicalBlock(scope: !316, file: !3, line: 1040, column: 21)
!316 = distinct !DILexicalBlock(scope: !311, file: !3, line: 1035, column: 28)
!317 = !DILocation(line: 1040, column: 38, scope: !315)
!318 = !DILocation(line: 1040, column: 21, scope: !316)
!319 = !DILocation(line: 1041, column: 34, scope: !320)
!320 = distinct !DILexicalBlock(scope: !315, file: !3, line: 1040, column: 46)
!321 = !DILocation(line: 1042, column: 17, scope: !320)
!322 = !DILocation(line: 1043, column: 13, scope: !316)
!323 = !DILocation(line: 1044, column: 9, scope: !312)
!324 = !DILocation(line: 1047, column: 13, scope: !325)
!325 = distinct !DILexicalBlock(scope: !303, file: !3, line: 1047, column: 13)
!326 = !DILocation(line: 1047, column: 26, scope: !325)
!327 = !DILocation(line: 1047, column: 13, scope: !303)
!328 = !DILocation(line: 1049, column: 9, scope: !329)
!329 = distinct !DILexicalBlock(scope: !325, file: !3, line: 1047, column: 33)
!330 = !DILocation(line: 1052, column: 22, scope: !303)
!331 = !DILocation(line: 1054, column: 13, scope: !303)
!332 = !DILocation(line: 1056, column: 1, scope: !303)
!333 = distinct !DISubprogram(name: "closer3", scope: !3, file: !3, line: 1058, type: !159, scopeLine: 1058, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!334 = !DILocation(line: 1060, column: 26, scope: !333)
!335 = !DILocation(line: 1061, column: 22, scope: !333)
!336 = !DILocation(line: 1062, column: 15, scope: !333)
!337 = !DILocation(line: 1064, column: 13, scope: !338)
!338 = distinct !DILexicalBlock(scope: !333, file: !3, line: 1064, column: 13)
!339 = !DILocation(line: 1064, column: 13, scope: !333)
!340 = !DILocation(line: 1065, column: 18, scope: !341)
!341 = distinct !DILexicalBlock(scope: !342, file: !3, line: 1065, column: 17)
!342 = distinct !DILexicalBlock(scope: !338, file: !3, line: 1064, column: 20)
!343 = !DILocation(line: 1065, column: 17, scope: !342)
!344 = !DILocation(line: 1070, column: 21, scope: !345)
!345 = distinct !DILexicalBlock(scope: !346, file: !3, line: 1070, column: 21)
!346 = distinct !DILexicalBlock(scope: !341, file: !3, line: 1065, column: 28)
!347 = !DILocation(line: 1070, column: 38, scope: !345)
!348 = !DILocation(line: 1070, column: 21, scope: !346)
!349 = !DILocation(line: 1071, column: 34, scope: !350)
!350 = distinct !DILexicalBlock(scope: !345, file: !3, line: 1070, column: 46)
!351 = !DILocation(line: 1072, column: 17, scope: !350)
!352 = !DILocation(line: 1073, column: 13, scope: !346)
!353 = !DILocation(line: 1074, column: 9, scope: !342)
!354 = !DILocation(line: 1077, column: 13, scope: !355)
!355 = distinct !DILexicalBlock(scope: !333, file: !3, line: 1077, column: 13)
!356 = !DILocation(line: 1077, column: 26, scope: !355)
!357 = !DILocation(line: 1077, column: 13, scope: !333)
!358 = !DILocation(line: 1079, column: 9, scope: !359)
!359 = distinct !DILexicalBlock(scope: !355, file: !3, line: 1077, column: 33)
!360 = !DILocation(line: 1082, column: 22, scope: !333)
!361 = !DILocation(line: 1084, column: 13, scope: !333)
!362 = !DILocation(line: 1085, column: 33, scope: !333)
!363 = !DILocation(line: 1087, column: 1, scope: !333)
!364 = distinct !DISubprogram(name: "writer1", scope: !3, file: !3, line: 1089, type: !159, scopeLine: 1089, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!365 = !DILocation(line: 1091, column: 15, scope: !364)
!366 = !DILocation(line: 1092, column: 22, scope: !364)
!367 = !DILocation(line: 1094, column: 13, scope: !368)
!368 = distinct !DILexicalBlock(scope: !364, file: !3, line: 1094, column: 13)
!369 = !DILocation(line: 1094, column: 13, scope: !364)
!370 = !DILocation(line: 1095, column: 18, scope: !371)
!371 = distinct !DILexicalBlock(scope: !372, file: !3, line: 1095, column: 17)
!372 = distinct !DILexicalBlock(scope: !368, file: !3, line: 1094, column: 20)
!373 = !DILocation(line: 1095, column: 17, scope: !372)
!374 = !DILocation(line: 1100, column: 21, scope: !375)
!375 = distinct !DILexicalBlock(scope: !376, file: !3, line: 1100, column: 21)
!376 = distinct !DILexicalBlock(scope: !371, file: !3, line: 1095, column: 28)
!377 = !DILocation(line: 1100, column: 38, scope: !375)
!378 = !DILocation(line: 1100, column: 21, scope: !376)
!379 = !DILocation(line: 1101, column: 34, scope: !380)
!380 = distinct !DILexicalBlock(scope: !375, file: !3, line: 1100, column: 46)
!381 = !DILocation(line: 1102, column: 17, scope: !380)
!382 = !DILocation(line: 1103, column: 13, scope: !376)
!383 = !DILocation(line: 1104, column: 9, scope: !372)
!384 = !DILocation(line: 1105, column: 13, scope: !364)
!385 = !DILocation(line: 1106, column: 13, scope: !386)
!386 = distinct !DILexicalBlock(scope: !364, file: !3, line: 1106, column: 13)
!387 = !DILocation(line: 1106, column: 36, scope: !386)
!388 = !DILocation(line: 1106, column: 13, scope: !364)
!389 = !DILocation(line: 1106, column: 59, scope: !386)
!390 = !DILocation(line: 1106, column: 42, scope: !386)
!391 = !DILocation(line: 1107, column: 13, scope: !392)
!392 = distinct !DILexicalBlock(scope: !364, file: !3, line: 1107, column: 13)
!393 = !DILocation(line: 1107, column: 36, scope: !392)
!394 = !DILocation(line: 1107, column: 13, scope: !364)
!395 = !DILocation(line: 1107, column: 59, scope: !392)
!396 = !DILocation(line: 1107, column: 42, scope: !392)
!397 = !DILocation(line: 1109, column: 1, scope: !364)
!398 = distinct !DISubprogram(name: "writer2", scope: !3, file: !3, line: 1111, type: !159, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!399 = !DILocation(line: 1113, column: 15, scope: !398)
!400 = !DILocation(line: 1114, column: 22, scope: !398)
!401 = !DILocation(line: 1116, column: 13, scope: !402)
!402 = distinct !DILexicalBlock(scope: !398, file: !3, line: 1116, column: 13)
!403 = !DILocation(line: 1116, column: 13, scope: !398)
!404 = !DILocation(line: 1117, column: 18, scope: !405)
!405 = distinct !DILexicalBlock(scope: !406, file: !3, line: 1117, column: 17)
!406 = distinct !DILexicalBlock(scope: !402, file: !3, line: 1116, column: 20)
!407 = !DILocation(line: 1117, column: 17, scope: !406)
!408 = !DILocation(line: 1122, column: 21, scope: !409)
!409 = distinct !DILexicalBlock(scope: !410, file: !3, line: 1122, column: 21)
!410 = distinct !DILexicalBlock(scope: !405, file: !3, line: 1117, column: 28)
!411 = !DILocation(line: 1122, column: 38, scope: !409)
!412 = !DILocation(line: 1122, column: 21, scope: !410)
!413 = !DILocation(line: 1123, column: 34, scope: !414)
!414 = distinct !DILexicalBlock(scope: !409, file: !3, line: 1122, column: 46)
!415 = !DILocation(line: 1124, column: 17, scope: !414)
!416 = !DILocation(line: 1125, column: 13, scope: !410)
!417 = !DILocation(line: 1126, column: 9, scope: !406)
!418 = !DILocation(line: 1127, column: 13, scope: !398)
!419 = !DILocation(line: 1129, column: 1, scope: !398)
!420 = distinct !DISubprogram(name: "writer3", scope: !3, file: !3, line: 1131, type: !159, scopeLine: 1131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!421 = !DILocation(line: 1133, column: 15, scope: !420)
!422 = !DILocation(line: 1134, column: 22, scope: !420)
!423 = !DILocation(line: 1136, column: 13, scope: !424)
!424 = distinct !DILexicalBlock(scope: !420, file: !3, line: 1136, column: 13)
!425 = !DILocation(line: 1136, column: 13, scope: !420)
!426 = !DILocation(line: 1137, column: 18, scope: !427)
!427 = distinct !DILexicalBlock(scope: !428, file: !3, line: 1137, column: 17)
!428 = distinct !DILexicalBlock(scope: !424, file: !3, line: 1136, column: 20)
!429 = !DILocation(line: 1137, column: 17, scope: !428)
!430 = !DILocation(line: 1142, column: 21, scope: !431)
!431 = distinct !DILexicalBlock(scope: !432, file: !3, line: 1142, column: 21)
!432 = distinct !DILexicalBlock(scope: !427, file: !3, line: 1137, column: 28)
!433 = !DILocation(line: 1142, column: 38, scope: !431)
!434 = !DILocation(line: 1142, column: 21, scope: !432)
!435 = !DILocation(line: 1143, column: 34, scope: !436)
!436 = distinct !DILexicalBlock(scope: !431, file: !3, line: 1142, column: 46)
!437 = !DILocation(line: 1144, column: 17, scope: !436)
!438 = !DILocation(line: 1145, column: 13, scope: !432)
!439 = !DILocation(line: 1146, column: 9, scope: !428)
!440 = !DILocation(line: 1147, column: 6, scope: !420)
!441 = !DILocation(line: 1149, column: 14, scope: !442)
!442 = distinct !DILexicalBlock(scope: !420, file: !3, line: 1149, column: 7)
!443 = !DILocation(line: 1149, column: 12, scope: !442)
!444 = !DILocation(line: 1149, column: 19, scope: !445)
!445 = distinct !DILexicalBlock(scope: !442, file: !3, line: 1149, column: 7)
!446 = !DILocation(line: 1149, column: 21, scope: !445)
!447 = !DILocation(line: 1149, column: 7, scope: !442)
!448 = !DILocation(line: 1150, column: 13, scope: !449)
!449 = distinct !DILexicalBlock(scope: !450, file: !3, line: 1150, column: 13)
!450 = distinct !DILexicalBlock(scope: !445, file: !3, line: 1149, column: 40)
!451 = !DILocation(line: 1150, column: 15, scope: !449)
!452 = !DILocation(line: 1150, column: 13, scope: !450)
!453 = !DILocation(line: 1150, column: 54, scope: !449)
!454 = !DILocation(line: 1150, column: 27, scope: !449)
!455 = !DILocation(line: 1151, column: 13, scope: !456)
!456 = distinct !DILexicalBlock(scope: !450, file: !3, line: 1151, column: 13)
!457 = !DILocation(line: 1151, column: 15, scope: !456)
!458 = !DILocation(line: 1151, column: 13, scope: !450)
!459 = !DILocation(line: 1151, column: 61, scope: !456)
!460 = !DILocation(line: 1151, column: 34, scope: !456)
!461 = !DILocation(line: 1152, column: 7, scope: !450)
!462 = !DILocation(line: 1149, column: 36, scope: !445)
!463 = !DILocation(line: 1149, column: 7, scope: !445)
!464 = distinct !{!464, !447, !465, !83}
!465 = !DILocation(line: 1152, column: 7, scope: !442)
!466 = !DILocation(line: 1153, column: 16, scope: !420)
!467 = !DILocation(line: 1153, column: 43, scope: !420)
!468 = !DILocation(line: 1153, column: 14, scope: !420)
!469 = !DILocation(line: 1154, column: 15, scope: !420)
!470 = !DILocation(line: 1154, column: 36, scope: !420)
!471 = !DILocation(line: 1154, column: 13, scope: !420)
!472 = !DILocation(line: 1155, column: 11, scope: !420)
!473 = !DILocation(line: 1157, column: 1, scope: !420)
!474 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 1159, type: !159, scopeLine: 1159, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!475 = !DILocation(line: 1160, column: 10, scope: !474)
!476 = !DILocation(line: 1161, column: 16, scope: !474)
!477 = !DILocation(line: 1162, column: 26, scope: !474)
!478 = !DILocation(line: 1163, column: 26, scope: !474)
!479 = !DILocation(line: 1164, column: 26, scope: !474)
!480 = !DILocation(line: 1165, column: 26, scope: !474)
!481 = !DILocation(line: 1166, column: 1, scope: !474)
!482 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 1168, type: !483, scopeLine: 1168, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!483 = !DISubroutineType(types: !484)
!484 = !{!10}
!485 = !DILocation(line: 1170, column: 9, scope: !482)
!486 = !DILocation(line: 1171, column: 16, scope: !482)
!487 = !DILocation(line: 1172, column: 26, scope: !482)
!488 = !DILocation(line: 1173, column: 26, scope: !482)
!489 = !DILocation(line: 1174, column: 26, scope: !482)
!490 = !DILocation(line: 1175, column: 26, scope: !482)
!491 = !DILocation(line: 1177, column: 3, scope: !482)
