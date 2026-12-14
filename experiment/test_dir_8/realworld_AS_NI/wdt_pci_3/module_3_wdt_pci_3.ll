; ModuleID = 'module_2_wdt_pci_3.ll'
source_filename = "wdt_pci_3.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@heartbeat = dso_local global i32 60, align 4, !dbg !0
@nowayout = dso_local global i32 0, align 4, !dbg !9
@wdtpci_lock = dso_local global i32 0, align 4, !dbg !24
@wdt_dc_port = dso_local global i8 0, align 1, !dbg !14
@expect_close = dso_local global i32 0, align 4, !dbg !26
@wdtpci_write_buf = dso_local global i8 0, align 1, !dbg !12
@.str = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.1 = private unnamed_addr constant [12 x i8] c"wdt_pci_3.c\00", align 1
@__PRETTY_FUNCTION__.wdtpci_release = private unnamed_addr constant [26 x i8] c"void wdtpci_release(void)\00", align 1
@open_sem = dso_local global i32 0, align 4, !dbg !21
@count = dso_local global i32 0, align 4, !dbg !50
@__PRETTY_FUNCTION__.task_main = private unnamed_addr constant [17 x i8] c"void task_main()\00", align 1
@cnt8 = dso_local global i32 0, align 4, !dbg !48
@__PRETTY_FUNCTION__.isr1 = private unnamed_addr constant [12 x i8] c"void isr1()\00", align 1
@cnt5 = dso_local global i32 0, align 4, !dbg !42
@cnt3 = dso_local global i32 0, align 4, !dbg !38
@cnt4 = dso_local global i32 0, align 4, !dbg !40
@__PRETTY_FUNCTION__.isr2 = private unnamed_addr constant [12 x i8] c"void isr2()\00", align 1
@cnt2 = dso_local global i32 0, align 4, !dbg !36
@cnt6 = dso_local global i32 0, align 4, !dbg !44
@cnt7 = dso_local global i32 0, align 4, !dbg !46
@__PRETTY_FUNCTION__.isr4 = private unnamed_addr constant [12 x i8] c"void isr4()\00", align 1
@cnt1 = dso_local global i32 0, align 4, !dbg !34
@jiffies = dso_local global i64 0, align 8, !dbg !16
@dev_count = dso_local global i32 0, align 4, !dbg !19
@io = dso_local global i32 0, align 4, !dbg !28
@irq = dso_local global i32 0, align 4, !dbg !30
@wd_heartbeat = dso_local global i32 0, align 4, !dbg !32
@buf = dso_local global i32 0, align 4, !dbg !52
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [5 x void ()*] [void ()* @isr1, void ()* @isr2, void ()* @isr3, void ()* @isr4, void ()* @task_main]
@__thread_functions__ = constant void ()** getelementptr inbounds ([5 x void ()*], [5 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 5
@__thread_priorities_internal_array = private constant [5 x i32] [i32 1, i32 2, i32 3, i32 4, i32 0]
@__thread_priorities__ = constant i32* getelementptr inbounds ([5 x i32], [5 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_lock(i32 %l) #0 !dbg !58 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !61, metadata !DIExpression()), !dbg !62
  br label %do.body, !dbg !63

do.body:                                          ; preds = %entry
  br label %while.cond, !dbg !64

while.cond:                                       ; preds = %while.body, %do.body
  %0 = load i32, i32* %l.addr, align 4, !dbg !66
  %tobool = icmp ne i32 %0, 0, !dbg !64
  br i1 %tobool, label %while.body, label %while.end, !dbg !64

while.body:                                       ; preds = %while.cond
  br label %while.cond, !dbg !64, !llvm.loop !67

while.end:                                        ; preds = %while.cond
  br label %do.end, !dbg !70

do.end:                                           ; preds = %while.end
  ret void, !dbg !71
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_unlock(i32 %l) #0 !dbg !72 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !73, metadata !DIExpression()), !dbg !74
  br label %do.body, !dbg !75

do.body:                                          ; preds = %entry
  store i32 0, i32* %l.addr, align 4, !dbg !76
  br label %do.end, !dbg !78

do.end:                                           ; preds = %do.body
  ret void, !dbg !79
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @outb(i32 %v, i32 %l) #0 !dbg !80 {
entry:
  %v.addr = alloca i32, align 4
  %l.addr = alloca i32, align 4
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !83, metadata !DIExpression()), !dbg !84
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !85, metadata !DIExpression()), !dbg !86
  br label %do.body, !dbg !87

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %v.addr, align 4, !dbg !88
  store i32 %0, i32* %l.addr, align 4, !dbg !90
  br label %do.end, !dbg !91

do.end:                                           ; preds = %do.body
  ret void, !dbg !92
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @udelay(i32 %t) #0 !dbg !93 {
entry:
  %t.addr = alloca i32, align 4
  store i32 %t, i32* %t.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %t.addr, metadata !94, metadata !DIExpression()), !dbg !95
  br label %do.body, !dbg !96

do.body:                                          ; preds = %entry
  br label %do.end, !dbg !97

do.end:                                           ; preds = %do.body
  ret void, !dbg !99
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @clear_bit(i32 %unused, i32 %v) #0 !dbg !100 {
entry:
  %unused.addr = alloca i32, align 4
  %v.addr = alloca i32, align 4
  store i32 %unused, i32* %unused.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %unused.addr, metadata !101, metadata !DIExpression()), !dbg !102
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !103, metadata !DIExpression()), !dbg !104
  br label %do.body, !dbg !105

do.body:                                          ; preds = %entry
  store i32 0, i32* %v.addr, align 4, !dbg !106
  br label %do.end, !dbg !108

do.end:                                           ; preds = %do.body
  ret void, !dbg !109
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @up(i32 %a) #0 !dbg !110 {
entry:
  %a.addr = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !111, metadata !DIExpression()), !dbg !112
  br label %do.body, !dbg !113

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %a.addr, align 4, !dbg !114
  %add = add nsw i32 %0, 1, !dbg !114
  store i32 %add, i32* %a.addr, align 4, !dbg !114
  br label %do.end, !dbg !116

do.end:                                           ; preds = %do.body
  ret void, !dbg !117
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdt_ctr_load(i32 %ctr, i32 %val) #0 !dbg !118 {
entry:
  %ctr.addr = alloca i32, align 4
  %val.addr = alloca i32, align 4
  store i32 %ctr, i32* %ctr.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %ctr.addr, metadata !119, metadata !DIExpression()), !dbg !120
  store i32 %val, i32* %val.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %val.addr, metadata !121, metadata !DIExpression()), !dbg !122
  br label %do.body, !dbg !123

do.body:                                          ; preds = %entry
  br label %do.end, !dbg !124

do.end:                                           ; preds = %do.body
  ret void, !dbg !126
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_stop() #0 !dbg !127 {
entry:
  br label %do.body, !dbg !130

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @wdtpci_lock, align 4, !dbg !131
  call void @spin_lock(i32 %0), !dbg !133
  %1 = load i8, i8* @wdt_dc_port, align 1, !dbg !134
  call void @wdt_ctr_load(i32 2, i32 0), !dbg !135
  %2 = load i32, i32* @wdtpci_lock, align 4, !dbg !136
  call void @spin_unlock(i32 %2), !dbg !137
  br label %do.end, !dbg !138

do.end:                                           ; preds = %do.body
  ret void, !dbg !139
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_write(i32 %count) #0 !dbg !140 {
entry:
  %count.addr = alloca i32, align 4
  store i32 %count, i32* %count.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addr, metadata !141, metadata !DIExpression()), !dbg !142
  br label %do.body, !dbg !143

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %count.addr, align 4, !dbg !144
  %tobool = icmp ne i32 %0, 0, !dbg !144
  br i1 %tobool, label %if.then, label %if.end6, !dbg !147

if.then:                                          ; preds = %do.body
  %1 = load i32, i32* @nowayout, align 4, !dbg !148
  %tobool1 = icmp ne i32 %1, 0, !dbg !148
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !151

if.then2:                                         ; preds = %if.then
  store i32 0, i32* @expect_close, align 4, !dbg !152
  %2 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !154
  %conv = sext i8 %2 to i32, !dbg !154
  %cmp = icmp eq i32 %conv, 86, !dbg !156
  br i1 %cmp, label %if.then4, label %if.end, !dbg !157

if.then4:                                         ; preds = %if.then2
  store i32 42, i32* @expect_close, align 4, !dbg !158
  br label %if.end, !dbg !160

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !161

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !162

if.end6:                                          ; preds = %if.end5, %do.body
  br label %do.end, !dbg !163

do.end:                                           ; preds = %if.end6
  ret void, !dbg !164
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_release() #0 !dbg !165 {
entry:
  br label %do.body, !dbg !166

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @expect_close, align 4, !dbg !167
  %cmp = icmp ne i32 %0, 42, !dbg !170
  br i1 %cmp, label %if.then, label %if.else, !dbg !171

if.then:                                          ; preds = %do.body
  call void @__assert_fail(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0), i8* getelementptr inbounds ([12 x i8], [12 x i8]* @.str.1, i64 0, i64 0), i32 666, i8* getelementptr inbounds ([26 x i8], [26 x i8]* @__PRETTY_FUNCTION__.wdtpci_release, i64 0, i64 0)) #5, !dbg !172
  unreachable, !dbg !172

if.else:                                          ; preds = %do.body
  call void @wdtpci_stop(), !dbg !176
  br label %if.end

if.end:                                           ; preds = %if.else
  store i32 0, i32* @expect_close, align 4, !dbg !178
  %1 = load i32, i32* @open_sem, align 4, !dbg !179
  call void @up(i32 %1), !dbg !180
  br label %do.end, !dbg !181

do.end:                                           ; preds = %if.end
  ret void, !dbg !182
}

; Function Attrs: noreturn nounwind
declare dso_local void @__assert_fail(i8*, i8*, i32, i8*) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_main() #0 !dbg !183 {
entry:
  call void @_sym_notify_basic_block(i64 90336816), !dbg !184
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !184
  call void @__schedule__(i32 28, i32 994, i32 4, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !184
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !184
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !185
  call void @__schedule__(i32 29, i32 995, i32 4, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !185
  store i32 42, i32* @expect_close, align 4, !dbg !185
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !186
  call void @__schedule__(i32 30, i32 996, i32 4, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !186
  store i32 1, i32* @count, align 4, !dbg !186
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !187
  call void @__schedule__(i32 31, i32 998, i32 4, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !187
  %1 = load i32, i32* @count, align 4, !dbg !187
  %2 = icmp eq i8* null, %0, !dbg !187
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !187

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !187
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !187
  br label %entry.split.split, !dbg !187

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !187
  %tobool = icmp ne i32 %1, 0, !dbg !187
  %6 = icmp eq i8* null, %5, !dbg !189
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !189

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 90341200, i32 0, i32 4, i32 998), !dbg !189
  br label %entry.split.split.split.split, !dbg !189

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !189

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 90337456), !dbg !190
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !190
  call void @__schedule__(i32 32, i32 999, i32 4, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !190
  %8 = load i32, i32* @nowayout, align 4, !dbg !190
  %9 = icmp eq i8* null, %7, !dbg !190
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !190

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !190
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !190
  br label %if.then.split.split, !dbg !190

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !190
  %tobool1 = icmp ne i32 %8, 0, !dbg !190
  %13 = icmp eq i8* null, %12, !dbg !193
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !193

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 90341728, i32 1, i32 4, i32 999), !dbg !193
  br label %if.then.split.split.split.split, !dbg !193

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !193

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 90337536), !dbg !194
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !194
  call void @__schedule__(i32 33, i32 1004, i32 4, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !194
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !194
  %16 = icmp eq i8* null, %14, !dbg !194
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !194

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !194
  br label %if.then2.split.split, !dbg !194

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !194
  %conv = sext i8 %15 to i32, !dbg !194
  %19 = icmp eq i8* null, %18, !dbg !197
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !197

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !197
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !197
  br label %if.then2.split.split.split.split, !dbg !197

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !197
  %cmp = icmp ne i32 %conv, 86, !dbg !197
  %23 = icmp eq i8* null, %22, !dbg !198
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !198

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 90342416, i32 2, i32 4, i32 1004), !dbg !198
  br label %if.then2.split.split.split.split.split.split, !dbg !198

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !198

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90337616), !dbg !199
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !199
  call void @__schedule__(i32 34, i32 1005, i32 4, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !199
  store i32 0, i32* @expect_close, align 4, !dbg !199
  br label %if.end, !dbg !201

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90337696), !dbg !202
  br label %if.end5, !dbg !202

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 90337776), !dbg !203
  br label %if.end6, !dbg !203

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 90337856), !dbg !204
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !204
  call void @__schedule__(i32 35, i32 1011, i32 4, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !204
  %25 = load i32, i32* @expect_close, align 4, !dbg !204
  %26 = icmp eq i8* null, %24, !dbg !206
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !206

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !206
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !206
  br label %if.end6.split.split, !dbg !206

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !206
  %cmp7 = icmp ne i32 %25, 42, !dbg !206
  %30 = icmp eq i8* null, %29, !dbg !207
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !207

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 90343664, i32 3, i32 4, i32 1011), !dbg !207
  br label %if.end6.split.split.split.split, !dbg !207

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !207

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 90337936), !dbg !208
  call void @_sym_notify_call(i64 90343952), !dbg !208
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !208
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !208
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !208
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !208
  call void @__dd4av_assert_fail__(i32 1012, i32 4), !dbg !208
  call void @_sym_notify_ret(i64 90343952), !dbg !208
  unreachable, !dbg !208

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 90338016)
  br label %if.end10

if.end10:                                         ; preds = %if.else
  call void @_sym_notify_basic_block(i64 90338096), !dbg !212
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !212
  call void @__schedule__(i32 36, i32 1016, i32 4, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !212
  store i32 0, i32* @expect_close, align 4, !dbg !212
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt8 to i64), i64 4, i1 true), !dbg !213
  call void @__schedule__(i32 37, i32 1018, i32 4, i32 0, i8* bitcast (i32* @cnt8 to i8*), i32 4), !dbg !213
  %32 = load i32, i32* @cnt8, align 4, !dbg !213
  %33 = icmp eq i8* null, %31, !dbg !213
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !213

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !213
  %35 = call i8* @_sym_build_add(i8* %31, i8* %34), !dbg !213
  br label %if.end10.split.split, !dbg !213

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !213
  %inc = add nsw i32 %32, 1, !dbg !213
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt8 to i64), i64 4, i8* %36, i1 true), !dbg !213
  call void @__schedule__(i32 38, i32 1018, i32 4, i32 1, i8* bitcast (i32* @cnt8 to i8*), i32 4), !dbg !213
  store i32 %inc, i32* @cnt8, align 4, !dbg !213
  call void @__schedule__(i32 -1, i32 1021, i32 4, i32 3, i8* null, i32 -1), !dbg !214
  ret void, !dbg !214
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr1() #0 !dbg !215 {
entry:
  call void @_sym_notify_basic_block(i64 90347040)
  %callId.addr.i1 = alloca i32, align 4
  %callId.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !216
  call void @__schedule__(i32 39, i32 1032, i32 0, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !216
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !216
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !217
  call void @__schedule__(i32 40, i32 1033, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !217
  store i32 42, i32* @expect_close, align 4, !dbg !217
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !218
  call void @__schedule__(i32 41, i32 1034, i32 0, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !218
  store i32 1, i32* @count, align 4, !dbg !218
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !219
  call void @__schedule__(i32 42, i32 1036, i32 0, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !219
  %1 = load i32, i32* @count, align 4, !dbg !219
  %2 = icmp eq i8* null, %0, !dbg !219
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !219

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !219
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !219
  br label %entry.split.split, !dbg !219

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !219
  %tobool = icmp ne i32 %1, 0, !dbg !219
  %6 = icmp eq i8* null, %5, !dbg !221
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !221

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 90351072, i32 4, i32 0, i32 1036), !dbg !221
  br label %entry.split.split.split.split, !dbg !221

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !221

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 90348352), !dbg !222
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !222
  call void @__schedule__(i32 43, i32 1037, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !222
  %8 = load i32, i32* @nowayout, align 4, !dbg !222
  %9 = icmp eq i8* null, %7, !dbg !222
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !222

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !222
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !222
  br label %if.then.split.split, !dbg !222

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !222
  %tobool1 = icmp ne i32 %8, 0, !dbg !222
  %13 = icmp eq i8* null, %12, !dbg !225
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !225

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 90351600, i32 5, i32 0, i32 1037), !dbg !225
  br label %if.then.split.split.split.split, !dbg !225

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !225

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 90348432), !dbg !226
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !226
  call void @__schedule__(i32 44, i32 1042, i32 0, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !226
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !226
  %16 = icmp eq i8* null, %14, !dbg !226
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !226

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !226
  br label %if.then2.split.split, !dbg !226

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !226
  %conv = sext i8 %15 to i32, !dbg !226
  %19 = icmp eq i8* null, %18, !dbg !229
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !229

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !229
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !229
  br label %if.then2.split.split.split.split, !dbg !229

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !229
  %cmp = icmp ne i32 %conv, 86, !dbg !229
  %23 = icmp eq i8* null, %22, !dbg !230
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !230

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 90352288, i32 6, i32 0, i32 1042), !dbg !230
  br label %if.then2.split.split.split.split.split.split, !dbg !230

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !230

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90348512), !dbg !231
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !231
  call void @__schedule__(i32 45, i32 1043, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !231
  store i32 0, i32* @expect_close, align 4, !dbg !231
  br label %if.end, !dbg !233

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90348592), !dbg !234
  br label %if.end5, !dbg !234

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 90348672), !dbg !235
  br label %if.end6, !dbg !235

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 90348752), !dbg !236
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !236
  call void @__schedule__(i32 46, i32 1049, i32 0, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !236
  %25 = load i32, i32* @expect_close, align 4, !dbg !236
  %26 = icmp eq i8* null, %24, !dbg !238
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !238

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !238
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !238
  br label %if.end6.split.split, !dbg !238

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !238
  %cmp7 = icmp ne i32 %25, 42, !dbg !238
  %30 = icmp eq i8* null, %29, !dbg !239
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !239

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 90353536, i32 7, i32 0, i32 1049), !dbg !239
  br label %if.end6.split.split.split.split, !dbg !239

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !239

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 90348832), !dbg !240
  call void @_sym_notify_call(i64 90353824), !dbg !240
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !240
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !240
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !240
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !240
  call void @__dd4av_assert_fail__(i32 1050, i32 0), !dbg !240
  call void @_sym_notify_ret(i64 90353824), !dbg !240
  unreachable, !dbg !240

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 90348912)
  br label %if.end10

if.end10:                                         ; preds = %if.else
  call void @_sym_notify_basic_block(i64 90348992), !dbg !244
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !244
  call void @__schedule__(i32 47, i32 1055, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !244
  store i32 0, i32* @expect_close, align 4, !dbg !244
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i1 true), !dbg !245
  call void @__schedule__(i32 48, i32 1057, i32 0, i32 0, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !245
  %32 = load i32, i32* @cnt5, align 4, !dbg !245
  %33 = icmp eq i8* null, %31, !dbg !245
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !245

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !245
  %35 = call i8* @_sym_build_add(i8* %31, i8* %34), !dbg !245
  br label %if.end10.split.split, !dbg !245

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !245
  %inc = add nsw i32 %32, 1, !dbg !245
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i8* %36, i1 true), !dbg !245
  call void @__schedule__(i32 49, i32 1057, i32 0, i32 1, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !245
  store i32 %inc, i32* @cnt5, align 4, !dbg !245
  %37 = bitcast i32* %callId.addr.i to i8*
  %38 = ptrtoint i32* %callId.addr.i to i64
  call void @_sym_write_memory(i64 %38, i64 4, i8* null, i1 true)
  store i32 1, i32* %callId.addr.i, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !246
  call void @__schedule__(i32 50, i32 1070, i32 0, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !246
  store i32 0, i32* @count, align 4, !dbg !246
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !249
  call void @__schedule__(i32 51, i32 1071, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !249
  store i32 0, i32* @expect_close, align 4, !dbg !249
  %39 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !250
  call void @__schedule__(i32 52, i32 1073, i32 0, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !250
  %40 = load i32, i32* @count, align 4, !dbg !250
  %41 = icmp eq i8* null, %39, !dbg !250
  br i1 %41, label %if.end10.split.split.split.split, label %if.end10.split.split.split, !dbg !250

if.end10.split.split.split:                       ; preds = %if.end10.split.split
  %42 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !250
  %43 = call i8* @_sym_build_not_equal(i8* %39, i8* %42), !dbg !250
  br label %if.end10.split.split.split.split, !dbg !250

if.end10.split.split.split.split:                 ; preds = %if.end10.split.split.split, %if.end10.split.split
  %44 = phi i8* [ null, %if.end10.split.split ], [ %43, %if.end10.split.split.split ], !dbg !250
  %tobool.i = icmp ne i32 %40, 0, !dbg !250
  %45 = icmp eq i8* null, %44, !dbg !252
  br i1 %45, label %if.end10.split.split.split.split.split.split, label %if.end10.split.split.split.split.split, !dbg !252

if.end10.split.split.split.split.split:           ; preds = %if.end10.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %44, i1 %tobool.i, i64 90547376, i32 8, i32 0, i32 1073), !dbg !252
  br label %if.end10.split.split.split.split.split.split, !dbg !252

if.end10.split.split.split.split.split.split:     ; preds = %if.end10.split.split.split.split.split, %if.end10.split.split.split.split
  br i1 %tobool.i, label %if.then.i, label %writer1_isr.exit, !dbg !252

if.then.i:                                        ; preds = %if.end10.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90558896), !dbg !253
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !253
  call void @__schedule__(i32 53, i32 1074, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !253
  %47 = load i32, i32* @nowayout, align 4, !dbg !253
  %48 = icmp eq i8* null, %46, !dbg !253
  br i1 %48, label %if.then.i.split.split, label %if.then.i.split, !dbg !253

if.then.i.split:                                  ; preds = %if.then.i
  %49 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !253
  %50 = call i8* @_sym_build_not_equal(i8* %46, i8* %49), !dbg !253
  br label %if.then.i.split.split, !dbg !253

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %51 = phi i8* [ null, %if.then.i ], [ %50, %if.then.i.split ], !dbg !253
  %tobool1.i = icmp ne i32 %47, 0, !dbg !253
  %52 = icmp eq i8* null, %51, !dbg !256
  br i1 %52, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !256

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %51, i1 %tobool1.i, i64 90557808, i32 9, i32 0, i32 1074), !dbg !256
  br label %if.then.i.split.split.split.split, !dbg !256

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !256

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 90566000), !dbg !257
  %53 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !257
  call void @__schedule__(i32 54, i32 1079, i32 0, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !257
  %54 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !257
  %55 = icmp eq i8* null, %53, !dbg !257
  br i1 %55, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !257

if.then2.i.split:                                 ; preds = %if.then2.i
  %56 = call i8* @_sym_build_sext(i8* %53, i8 24), !dbg !257
  br label %if.then2.i.split.split, !dbg !257

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %57 = phi i8* [ null, %if.then2.i ], [ %56, %if.then2.i.split ], !dbg !257
  %conv.i = sext i8 %54 to i32, !dbg !257
  %58 = icmp eq i8* null, %57, !dbg !260
  br i1 %58, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !260

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %59 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !260
  %60 = call i8* @_sym_build_not_equal(i8* %57, i8* %59), !dbg !260
  br label %if.then2.i.split.split.split.split, !dbg !260

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %61 = phi i8* [ null, %if.then2.i.split.split ], [ %60, %if.then2.i.split.split.split ], !dbg !260
  %cmp.i = icmp ne i32 %conv.i, 86, !dbg !260
  %62 = icmp eq i8* null, %61, !dbg !261
  br i1 %62, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !261

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %61, i1 %cmp.i, i64 90558592, i32 10, i32 0, i32 1079), !dbg !261
  br label %if.then2.i.split.split.split.split.split.split, !dbg !261

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !261

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90565264), !dbg !262
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !262
  call void @__schedule__(i32 55, i32 1080, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !262
  store i32 0, i32* @expect_close, align 4, !dbg !262
  br label %if.end.i, !dbg !264

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90564880), !dbg !265
  br label %if.end5.i, !dbg !265

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 90565072), !dbg !266
  br label %writer1_isr.exit, !dbg !266

writer1_isr.exit:                                 ; preds = %if.end5.i, %if.end10.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90303200), !dbg !267
  %63 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !267
  call void @__schedule__(i32 56, i32 1084, i32 0, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !267
  %64 = load i32, i32* @cnt3, align 4, !dbg !267
  %65 = icmp eq i8* null, %63, !dbg !267
  br i1 %65, label %writer1_isr.exit.split.split, label %writer1_isr.exit.split, !dbg !267

writer1_isr.exit.split:                           ; preds = %writer1_isr.exit
  %66 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !267
  %67 = call i8* @_sym_build_add(i8* %63, i8* %66), !dbg !267
  br label %writer1_isr.exit.split.split, !dbg !267

writer1_isr.exit.split.split:                     ; preds = %writer1_isr.exit.split, %writer1_isr.exit
  %68 = phi i8* [ null, %writer1_isr.exit ], [ %67, %writer1_isr.exit.split ], !dbg !267
  %inc.i = add nsw i32 %64, 1, !dbg !267
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %68, i1 true), !dbg !267
  call void @__schedule__(i32 57, i32 1084, i32 0, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !267
  store i32 %inc.i, i32* @cnt3, align 4, !dbg !267
  %69 = bitcast i32* %callId.addr.i to i8*, !dbg !268
  %70 = bitcast i32* %callId.addr.i1 to i8*
  %71 = ptrtoint i32* %callId.addr.i1 to i64
  call void @_sym_write_memory(i64 %71, i64 4, i8* null, i1 true)
  store i32 1, i32* %callId.addr.i1, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !269
  call void @__schedule__(i32 58, i32 1093, i32 0, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !269
  store i32 0, i32* @count, align 4, !dbg !269
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !272
  call void @__schedule__(i32 59, i32 1094, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !272
  store i32 0, i32* @expect_close, align 4, !dbg !272
  %72 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !273
  call void @__schedule__(i32 60, i32 1096, i32 0, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !273
  %73 = load i32, i32* @count, align 4, !dbg !273
  %74 = icmp eq i8* null, %72, !dbg !273
  br i1 %74, label %writer1_isr.exit.split.split.split.split, label %writer1_isr.exit.split.split.split, !dbg !273

writer1_isr.exit.split.split.split:               ; preds = %writer1_isr.exit.split.split
  %75 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !273
  %76 = call i8* @_sym_build_not_equal(i8* %72, i8* %75), !dbg !273
  br label %writer1_isr.exit.split.split.split.split, !dbg !273

writer1_isr.exit.split.split.split.split:         ; preds = %writer1_isr.exit.split.split.split, %writer1_isr.exit.split.split
  %77 = phi i8* [ null, %writer1_isr.exit.split.split ], [ %76, %writer1_isr.exit.split.split.split ], !dbg !273
  %tobool.i2 = icmp ne i32 %73, 0, !dbg !273
  %78 = icmp eq i8* null, %77, !dbg !275
  br i1 %78, label %writer1_isr.exit.split.split.split.split.split.split, label %writer1_isr.exit.split.split.split.split.split, !dbg !275

writer1_isr.exit.split.split.split.split.split:   ; preds = %writer1_isr.exit.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %77, i1 %tobool.i2, i64 90305232, i32 11, i32 0, i32 1096), !dbg !275
  br label %writer1_isr.exit.split.split.split.split.split.split, !dbg !275

writer1_isr.exit.split.split.split.split.split.split: ; preds = %writer1_isr.exit.split.split.split.split.split, %writer1_isr.exit.split.split.split.split
  br i1 %tobool.i2, label %if.then.i4, label %writer2_isr.exit, !dbg !275

if.then.i4:                                       ; preds = %writer1_isr.exit.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90575840), !dbg !276
  %79 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !276
  call void @__schedule__(i32 61, i32 1097, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !276
  %80 = load i32, i32* @nowayout, align 4, !dbg !276
  %81 = icmp eq i8* null, %79, !dbg !276
  br i1 %81, label %if.then.i4.split.split, label %if.then.i4.split, !dbg !276

if.then.i4.split:                                 ; preds = %if.then.i4
  %82 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !276
  %83 = call i8* @_sym_build_not_equal(i8* %79, i8* %82), !dbg !276
  br label %if.then.i4.split.split, !dbg !276

if.then.i4.split.split:                           ; preds = %if.then.i4.split, %if.then.i4
  %84 = phi i8* [ null, %if.then.i4 ], [ %83, %if.then.i4.split ], !dbg !276
  %tobool1.i3 = icmp ne i32 %80, 0, !dbg !276
  %85 = icmp eq i8* null, %84, !dbg !279
  br i1 %85, label %if.then.i4.split.split.split.split, label %if.then.i4.split.split.split, !dbg !279

if.then.i4.split.split.split:                     ; preds = %if.then.i4.split.split
  call void @_sym_push_path_constraint_schedule(i8* %84, i1 %tobool1.i3, i64 90576368, i32 12, i32 0, i32 1097), !dbg !279
  br label %if.then.i4.split.split.split.split, !dbg !279

if.then.i4.split.split.split.split:               ; preds = %if.then.i4.split.split.split, %if.then.i4.split.split
  br i1 %tobool1.i3, label %if.end5.i10, label %if.then2.i7, !dbg !279

if.then2.i7:                                      ; preds = %if.then.i4.split.split.split.split
  call void @_sym_notify_basic_block(i64 90576448), !dbg !280
  %86 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !280
  call void @__schedule__(i32 62, i32 1102, i32 0, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !280
  %87 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !280
  %88 = icmp eq i8* null, %86, !dbg !280
  br i1 %88, label %if.then2.i7.split.split, label %if.then2.i7.split, !dbg !280

if.then2.i7.split:                                ; preds = %if.then2.i7
  %89 = call i8* @_sym_build_sext(i8* %86, i8 24), !dbg !280
  br label %if.then2.i7.split.split, !dbg !280

if.then2.i7.split.split:                          ; preds = %if.then2.i7.split, %if.then2.i7
  %90 = phi i8* [ null, %if.then2.i7 ], [ %89, %if.then2.i7.split ], !dbg !280
  %conv.i5 = sext i8 %87 to i32, !dbg !280
  %91 = icmp eq i8* null, %90, !dbg !283
  br i1 %91, label %if.then2.i7.split.split.split.split, label %if.then2.i7.split.split.split, !dbg !283

if.then2.i7.split.split.split:                    ; preds = %if.then2.i7.split.split
  %92 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !283
  %93 = call i8* @_sym_build_not_equal(i8* %90, i8* %92), !dbg !283
  br label %if.then2.i7.split.split.split.split, !dbg !283

if.then2.i7.split.split.split.split:              ; preds = %if.then2.i7.split.split.split, %if.then2.i7.split.split
  %94 = phi i8* [ null, %if.then2.i7.split.split ], [ %93, %if.then2.i7.split.split.split ], !dbg !283
  %cmp.i6 = icmp ne i32 %conv.i5, 86, !dbg !283
  %95 = icmp eq i8* null, %94, !dbg !284
  br i1 %95, label %if.then2.i7.split.split.split.split.split.split, label %if.then2.i7.split.split.split.split.split, !dbg !284

if.then2.i7.split.split.split.split.split:        ; preds = %if.then2.i7.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %94, i1 %cmp.i6, i64 90577072, i32 13, i32 0, i32 1102), !dbg !284
  br label %if.then2.i7.split.split.split.split.split.split, !dbg !284

if.then2.i7.split.split.split.split.split.split:  ; preds = %if.then2.i7.split.split.split.split.split, %if.then2.i7.split.split.split.split
  br i1 %cmp.i6, label %if.then4.i8, label %if.end.i9, !dbg !284

if.then4.i8:                                      ; preds = %if.then2.i7.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90577664), !dbg !285
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !285
  call void @__schedule__(i32 63, i32 1103, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !285
  store i32 0, i32* @expect_close, align 4, !dbg !285
  br label %if.end.i9, !dbg !287

if.end.i9:                                        ; preds = %if.then4.i8, %if.then2.i7.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90577184), !dbg !288
  br label %if.end5.i10, !dbg !288

if.end5.i10:                                      ; preds = %if.end.i9, %if.then.i4.split.split.split.split
  call void @_sym_notify_basic_block(i64 90577424), !dbg !289
  br label %writer2_isr.exit, !dbg !289

writer2_isr.exit:                                 ; preds = %if.end5.i10, %writer1_isr.exit.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90567888), !dbg !290
  %96 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !290
  call void @__schedule__(i32 64, i32 1107, i32 0, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !290
  %97 = load i32, i32* @cnt4, align 4, !dbg !290
  %98 = icmp eq i8* null, %96, !dbg !290
  br i1 %98, label %writer2_isr.exit.split.split, label %writer2_isr.exit.split, !dbg !290

writer2_isr.exit.split:                           ; preds = %writer2_isr.exit
  %99 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !290
  %100 = call i8* @_sym_build_add(i8* %96, i8* %99), !dbg !290
  br label %writer2_isr.exit.split.split, !dbg !290

writer2_isr.exit.split.split:                     ; preds = %writer2_isr.exit.split, %writer2_isr.exit
  %101 = phi i8* [ null, %writer2_isr.exit ], [ %100, %writer2_isr.exit.split ], !dbg !290
  %inc.i11 = add nsw i32 %97, 1, !dbg !290
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %101, i1 true), !dbg !290
  call void @__schedule__(i32 65, i32 1107, i32 0, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !290
  store i32 %inc.i11, i32* @cnt4, align 4, !dbg !290
  %102 = bitcast i32* %callId.addr.i1 to i8*, !dbg !291
  call void @__schedule__(i32 -1, i32 1062, i32 0, i32 3, i8* null, i32 -1), !dbg !292
  ret void, !dbg !292
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer1_isr(i32 %callId) #0 !dbg !247 {
entry:
  %callId.addr = alloca i32, align 4
  store i32 %callId, i32* %callId.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %callId.addr, metadata !293, metadata !DIExpression()), !dbg !294
  store i32 0, i32* @count, align 4, !dbg !295
  store i32 0, i32* @expect_close, align 4, !dbg !296
  %0 = load i32, i32* @count, align 4, !dbg !297
  %tobool = icmp ne i32 %0, 0, !dbg !297
  br i1 %tobool, label %if.then, label %if.end6, !dbg !298

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @nowayout, align 4, !dbg !299
  %tobool1 = icmp ne i32 %1, 0, !dbg !299
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !300

if.then2:                                         ; preds = %if.then
  %2 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !301
  %conv = sext i8 %2 to i32, !dbg !301
  %cmp = icmp ne i32 %conv, 86, !dbg !302
  br i1 %cmp, label %if.then4, label %if.end, !dbg !303

if.then4:                                         ; preds = %if.then2
  store i32 0, i32* @expect_close, align 4, !dbg !304
  br label %if.end, !dbg !305

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !306

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !307

if.end6:                                          ; preds = %if.end5, %entry
  %3 = load i32, i32* @cnt3, align 4, !dbg !308
  %inc = add nsw i32 %3, 1, !dbg !308
  store i32 %inc, i32* @cnt3, align 4, !dbg !308
  ret void, !dbg !309
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer2_isr(i32 %callId) #0 !dbg !270 {
entry:
  %callId.addr = alloca i32, align 4
  store i32 %callId, i32* %callId.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %callId.addr, metadata !310, metadata !DIExpression()), !dbg !311
  store i32 0, i32* @count, align 4, !dbg !312
  store i32 0, i32* @expect_close, align 4, !dbg !313
  %0 = load i32, i32* @count, align 4, !dbg !314
  %tobool = icmp ne i32 %0, 0, !dbg !314
  br i1 %tobool, label %if.then, label %if.end6, !dbg !315

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @nowayout, align 4, !dbg !316
  %tobool1 = icmp ne i32 %1, 0, !dbg !316
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !317

if.then2:                                         ; preds = %if.then
  %2 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !318
  %conv = sext i8 %2 to i32, !dbg !318
  %cmp = icmp ne i32 %conv, 86, !dbg !319
  br i1 %cmp, label %if.then4, label %if.end, !dbg !320

if.then4:                                         ; preds = %if.then2
  store i32 0, i32* @expect_close, align 4, !dbg !321
  br label %if.end, !dbg !322

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !323

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !324

if.end6:                                          ; preds = %if.end5, %entry
  %3 = load i32, i32* @cnt4, align 4, !dbg !325
  %inc = add nsw i32 %3, 1, !dbg !325
  store i32 %inc, i32* @cnt4, align 4, !dbg !325
  ret void, !dbg !326
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr2() #0 !dbg !327 {
entry:
  call void @_sym_notify_basic_block(i64 90372032)
  %callId.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !328
  call void @__schedule__(i32 66, i32 1120, i32 1, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !328
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !328
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !329
  call void @__schedule__(i32 67, i32 1121, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !329
  store i32 42, i32* @expect_close, align 4, !dbg !329
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !330
  call void @__schedule__(i32 68, i32 1122, i32 1, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !330
  store i32 1, i32* @count, align 4, !dbg !330
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !331
  call void @__schedule__(i32 69, i32 1124, i32 1, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !331
  %1 = load i32, i32* @count, align 4, !dbg !331
  %2 = icmp eq i8* null, %0, !dbg !331
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !331

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !331
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !331
  br label %entry.split.split, !dbg !331

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !331
  %tobool = icmp ne i32 %1, 0, !dbg !331
  %6 = icmp eq i8* null, %5, !dbg !333
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !333

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 90375920, i32 14, i32 1, i32 1124), !dbg !333
  br label %entry.split.split.split.split, !dbg !333

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !333

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 90373264), !dbg !334
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !334
  call void @__schedule__(i32 70, i32 1125, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !334
  %8 = load i32, i32* @nowayout, align 4, !dbg !334
  %9 = icmp eq i8* null, %7, !dbg !334
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !334

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !334
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !334
  br label %if.then.split.split, !dbg !334

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !334
  %tobool1 = icmp ne i32 %8, 0, !dbg !334
  %13 = icmp eq i8* null, %12, !dbg !337
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !337

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 90376448, i32 15, i32 1, i32 1125), !dbg !337
  br label %if.then.split.split.split.split, !dbg !337

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !337

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 90373344), !dbg !338
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !338
  call void @__schedule__(i32 71, i32 1130, i32 1, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !338
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !338
  %16 = icmp eq i8* null, %14, !dbg !338
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !338

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !338
  br label %if.then2.split.split, !dbg !338

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !338
  %conv = sext i8 %15 to i32, !dbg !338
  %19 = icmp eq i8* null, %18, !dbg !341
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !341

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !341
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !341
  br label %if.then2.split.split.split.split, !dbg !341

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !341
  %cmp = icmp ne i32 %conv, 86, !dbg !341
  %23 = icmp eq i8* null, %22, !dbg !342
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !342

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 90377136, i32 16, i32 1, i32 1130), !dbg !342
  br label %if.then2.split.split.split.split.split.split, !dbg !342

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !342

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90373424), !dbg !343
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !343
  call void @__schedule__(i32 72, i32 1131, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !343
  store i32 0, i32* @expect_close, align 4, !dbg !343
  br label %if.end, !dbg !345

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90373504), !dbg !346
  br label %if.end5, !dbg !346

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 90373584), !dbg !347
  br label %if.end6, !dbg !347

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 90373664), !dbg !348
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !348
  call void @__schedule__(i32 73, i32 1137, i32 1, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !348
  %25 = load i32, i32* @expect_close, align 4, !dbg !348
  %26 = icmp eq i8* null, %24, !dbg !350
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !350

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !350
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !350
  br label %if.end6.split.split, !dbg !350

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !350
  %cmp7 = icmp ne i32 %25, 42, !dbg !350
  %30 = icmp eq i8* null, %29, !dbg !351
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !351

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 90378384, i32 17, i32 1, i32 1137), !dbg !351
  br label %if.end6.split.split.split.split, !dbg !351

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !351

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 90373744), !dbg !352
  call void @_sym_notify_call(i64 90378672), !dbg !352
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !352
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !352
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !352
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !352
  call void @__dd4av_assert_fail__(i32 1138, i32 1), !dbg !352
  call void @_sym_notify_ret(i64 90378672), !dbg !352
  unreachable, !dbg !352

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 90373824)
  br label %if.end10

if.end10:                                         ; preds = %if.else
  call void @_sym_notify_basic_block(i64 90373904), !dbg !356
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !356
  call void @__schedule__(i32 74, i32 1143, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !356
  store i32 0, i32* @expect_close, align 4, !dbg !356
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !357
  call void @__schedule__(i32 75, i32 1145, i32 1, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !357
  %32 = load i32, i32* @cnt2, align 4, !dbg !357
  %33 = icmp eq i8* null, %31, !dbg !357
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !357

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !357
  %35 = call i8* @_sym_build_add(i8* %31, i8* %34), !dbg !357
  br label %if.end10.split.split, !dbg !357

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !357
  %inc = add nsw i32 %32, 1, !dbg !357
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %36, i1 true), !dbg !357
  call void @__schedule__(i32 76, i32 1145, i32 1, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !357
  store i32 %inc, i32* @cnt2, align 4, !dbg !357
  %37 = bitcast i32* %callId.addr.i to i8*
  %38 = ptrtoint i32* %callId.addr.i to i64
  call void @_sym_write_memory(i64 %38, i64 4, i8* null, i1 true)
  store i32 2, i32* %callId.addr.i, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !358
  call void @__schedule__(i32 77, i32 1158, i32 1, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !358
  store i32 0, i32* @count, align 4, !dbg !358
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !361
  call void @__schedule__(i32 78, i32 1159, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !361
  store i32 0, i32* @expect_close, align 4, !dbg !361
  %39 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !362
  call void @__schedule__(i32 79, i32 1161, i32 1, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !362
  %40 = load i32, i32* @count, align 4, !dbg !362
  %41 = icmp eq i8* null, %39, !dbg !362
  br i1 %41, label %if.end10.split.split.split.split, label %if.end10.split.split.split, !dbg !362

if.end10.split.split.split:                       ; preds = %if.end10.split.split
  %42 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !362
  %43 = call i8* @_sym_build_not_equal(i8* %39, i8* %42), !dbg !362
  br label %if.end10.split.split.split.split, !dbg !362

if.end10.split.split.split.split:                 ; preds = %if.end10.split.split.split, %if.end10.split.split
  %44 = phi i8* [ null, %if.end10.split.split ], [ %43, %if.end10.split.split.split ], !dbg !362
  %tobool.i = icmp ne i32 %40, 0, !dbg !362
  %45 = icmp eq i8* null, %44, !dbg !364
  br i1 %45, label %if.end10.split.split.split.split.split.split, label %if.end10.split.split.split.split.split, !dbg !364

if.end10.split.split.split.split.split:           ; preds = %if.end10.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %44, i1 %tobool.i, i64 90569376, i32 18, i32 1, i32 1161), !dbg !364
  br label %if.end10.split.split.split.split.split.split, !dbg !364

if.end10.split.split.split.split.split.split:     ; preds = %if.end10.split.split.split.split.split, %if.end10.split.split.split.split
  br i1 %tobool.i, label %if.then.i, label %writer3_isr.exit, !dbg !364

if.then.i:                                        ; preds = %if.end10.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90569904), !dbg !365
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !365
  call void @__schedule__(i32 80, i32 1162, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !365
  %47 = load i32, i32* @nowayout, align 4, !dbg !365
  %48 = icmp eq i8* null, %46, !dbg !365
  br i1 %48, label %if.then.i.split.split, label %if.then.i.split, !dbg !365

if.then.i.split:                                  ; preds = %if.then.i
  %49 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !365
  %50 = call i8* @_sym_build_not_equal(i8* %46, i8* %49), !dbg !365
  br label %if.then.i.split.split, !dbg !365

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %51 = phi i8* [ null, %if.then.i ], [ %50, %if.then.i.split ], !dbg !365
  %tobool1.i = icmp ne i32 %47, 0, !dbg !365
  %52 = icmp eq i8* null, %51, !dbg !368
  br i1 %52, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !368

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %51, i1 %tobool1.i, i64 90570432, i32 19, i32 1, i32 1162), !dbg !368
  br label %if.then.i.split.split.split.split, !dbg !368

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !368

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 90570512), !dbg !369
  %53 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !369
  call void @__schedule__(i32 81, i32 1167, i32 1, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !369
  %54 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !369
  %55 = icmp eq i8* null, %53, !dbg !369
  br i1 %55, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !369

if.then2.i.split:                                 ; preds = %if.then2.i
  %56 = call i8* @_sym_build_sext(i8* %53, i8 24), !dbg !369
  br label %if.then2.i.split.split, !dbg !369

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %57 = phi i8* [ null, %if.then2.i ], [ %56, %if.then2.i.split ], !dbg !369
  %conv.i = sext i8 %54 to i32, !dbg !369
  %58 = icmp eq i8* null, %57, !dbg !372
  br i1 %58, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !372

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %59 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !372
  %60 = call i8* @_sym_build_not_equal(i8* %57, i8* %59), !dbg !372
  br label %if.then2.i.split.split.split.split, !dbg !372

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %61 = phi i8* [ null, %if.then2.i.split.split ], [ %60, %if.then2.i.split.split.split ], !dbg !372
  %cmp.i = icmp ne i32 %conv.i, 86, !dbg !372
  %62 = icmp eq i8* null, %61, !dbg !373
  br i1 %62, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !373

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %61, i1 %cmp.i, i64 90571168, i32 20, i32 1, i32 1167), !dbg !373
  br label %if.then2.i.split.split.split.split.split.split, !dbg !373

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !373

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90571760), !dbg !374
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !374
  call void @__schedule__(i32 82, i32 1168, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !374
  store i32 0, i32* @expect_close, align 4, !dbg !374
  br label %if.end.i, !dbg !376

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90571280), !dbg !377
  br label %if.end5.i, !dbg !377

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 90571520), !dbg !378
  br label %writer3_isr.exit, !dbg !378

writer3_isr.exit:                                 ; preds = %if.end5.i, %if.end10.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90574416), !dbg !379
  %63 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt6 to i64), i64 4, i1 true), !dbg !379
  call void @__schedule__(i32 83, i32 1172, i32 1, i32 0, i8* bitcast (i32* @cnt6 to i8*), i32 4), !dbg !379
  %64 = load i32, i32* @cnt6, align 4, !dbg !379
  %65 = icmp eq i8* null, %63, !dbg !379
  br i1 %65, label %writer3_isr.exit.split.split, label %writer3_isr.exit.split, !dbg !379

writer3_isr.exit.split:                           ; preds = %writer3_isr.exit
  %66 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !379
  %67 = call i8* @_sym_build_add(i8* %63, i8* %66), !dbg !379
  br label %writer3_isr.exit.split.split, !dbg !379

writer3_isr.exit.split.split:                     ; preds = %writer3_isr.exit.split, %writer3_isr.exit
  %68 = phi i8* [ null, %writer3_isr.exit ], [ %67, %writer3_isr.exit.split ], !dbg !379
  %inc.i = add nsw i32 %64, 1, !dbg !379
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt6 to i64), i64 4, i8* %68, i1 true), !dbg !379
  call void @__schedule__(i32 84, i32 1172, i32 1, i32 1, i8* bitcast (i32* @cnt6 to i8*), i32 4), !dbg !379
  store i32 %inc.i, i32* @cnt6, align 4, !dbg !379
  %69 = bitcast i32* %callId.addr.i to i8*, !dbg !380
  call void @__schedule__(i32 -1, i32 1148, i32 1, i32 3, i8* null, i32 -1), !dbg !381
  ret void, !dbg !381
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer3_isr(i32 %callId) #0 !dbg !359 {
entry:
  %callId.addr = alloca i32, align 4
  store i32 %callId, i32* %callId.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %callId.addr, metadata !382, metadata !DIExpression()), !dbg !383
  store i32 0, i32* @count, align 4, !dbg !384
  store i32 0, i32* @expect_close, align 4, !dbg !385
  %0 = load i32, i32* @count, align 4, !dbg !386
  %tobool = icmp ne i32 %0, 0, !dbg !386
  br i1 %tobool, label %if.then, label %if.end6, !dbg !387

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @nowayout, align 4, !dbg !388
  %tobool1 = icmp ne i32 %1, 0, !dbg !388
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !389

if.then2:                                         ; preds = %if.then
  %2 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !390
  %conv = sext i8 %2 to i32, !dbg !390
  %cmp = icmp ne i32 %conv, 86, !dbg !391
  br i1 %cmp, label %if.then4, label %if.end, !dbg !392

if.then4:                                         ; preds = %if.then2
  store i32 0, i32* @expect_close, align 4, !dbg !393
  br label %if.end, !dbg !394

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !395

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !396

if.end6:                                          ; preds = %if.end5, %entry
  %3 = load i32, i32* @cnt6, align 4, !dbg !397
  %inc = add nsw i32 %3, 1, !dbg !397
  store i32 %inc, i32* @cnt6, align 4, !dbg !397
  ret void, !dbg !398
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr3() #0 !dbg !399 {
entry:
  call void @_sym_notify_basic_block(i64 90386304), !dbg !400
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !400
  call void @__schedule__(i32 85, i32 1182, i32 2, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !400
  store i32 0, i32* @count, align 4, !dbg !400
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !401
  call void @__schedule__(i32 86, i32 1183, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !401
  store i32 0, i32* @expect_close, align 4, !dbg !401
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !402
  call void @__schedule__(i32 87, i32 1185, i32 2, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !402
  %1 = load i32, i32* @count, align 4, !dbg !402
  %2 = icmp eq i8* null, %0, !dbg !402
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !402

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !402
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !402
  br label %entry.split.split, !dbg !402

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !402
  %tobool = icmp ne i32 %1, 0, !dbg !402
  %6 = icmp eq i8* null, %5, !dbg !404
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !404

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 90345216, i32 21, i32 2, i32 1185), !dbg !404
  br label %entry.split.split.split.split, !dbg !404

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !404

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 90387536), !dbg !405
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !405
  call void @__schedule__(i32 88, i32 1186, i32 2, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !405
  %8 = load i32, i32* @nowayout, align 4, !dbg !405
  %9 = icmp eq i8* null, %7, !dbg !405
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !405

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !405
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !405
  br label %if.then.split.split, !dbg !405

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !405
  %tobool1 = icmp ne i32 %8, 0, !dbg !405
  %13 = icmp eq i8* null, %12, !dbg !408
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !408

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 90345744, i32 22, i32 2, i32 1186), !dbg !408
  br label %if.then.split.split.split.split, !dbg !408

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !408

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 90387616), !dbg !409
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !409
  call void @__schedule__(i32 89, i32 1191, i32 2, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !409
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !409
  %16 = icmp eq i8* null, %14, !dbg !409
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !409

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !409
  br label %if.then2.split.split, !dbg !409

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !409
  %conv = sext i8 %15 to i32, !dbg !409
  %19 = icmp eq i8* null, %18, !dbg !412
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !412

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !412
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !412
  br label %if.then2.split.split.split.split, !dbg !412

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !412
  %cmp = icmp ne i32 %conv, 86, !dbg !412
  %23 = icmp eq i8* null, %22, !dbg !413
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !413

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 90346432, i32 23, i32 2, i32 1191), !dbg !413
  br label %if.then2.split.split.split.split.split.split, !dbg !413

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !413

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90387696), !dbg !414
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !414
  call void @__schedule__(i32 90, i32 1192, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !414
  store i32 0, i32* @expect_close, align 4, !dbg !414
  br label %if.end, !dbg !416

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90387776), !dbg !417
  br label %if.end5, !dbg !417

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 90387856), !dbg !418
  br label %if.end6, !dbg !418

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 90387936), !dbg !419
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt7 to i64), i64 4, i1 true), !dbg !419
  call void @__schedule__(i32 91, i32 1196, i32 2, i32 0, i8* bitcast (i32* @cnt7 to i8*), i32 4), !dbg !419
  %25 = load i32, i32* @cnt7, align 4, !dbg !419
  %26 = icmp eq i8* null, %24, !dbg !419
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !419

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !419
  %28 = call i8* @_sym_build_add(i8* %24, i8* %27), !dbg !419
  br label %if.end6.split.split, !dbg !419

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !419
  %inc = add nsw i32 %25, 1, !dbg !419
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt7 to i64), i64 4, i8* %29, i1 true), !dbg !419
  call void @__schedule__(i32 92, i32 1196, i32 2, i32 1, i8* bitcast (i32* @cnt7 to i8*), i32 4), !dbg !419
  store i32 %inc, i32* @cnt7, align 4, !dbg !419
  call void @__schedule__(i32 -1, i32 1199, i32 2, i32 3, i8* null, i32 -1), !dbg !420
  ret void, !dbg !420
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr4() #0 !dbg !421 {
entry:
  call void @_sym_notify_basic_block(i64 90393952), !dbg !422
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !422
  call void @__schedule__(i32 93, i32 1209, i32 3, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !422
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !422
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !423
  call void @__schedule__(i32 94, i32 1210, i32 3, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !423
  store i32 42, i32* @expect_close, align 4, !dbg !423
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !424
  call void @__schedule__(i32 95, i32 1211, i32 3, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !424
  store i32 1, i32* @count, align 4, !dbg !424
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !425
  call void @__schedule__(i32 96, i32 1213, i32 3, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !425
  %1 = load i32, i32* @count, align 4, !dbg !425
  %2 = icmp eq i8* null, %0, !dbg !425
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !425

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !425
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !425
  br label %entry.split.split, !dbg !425

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !425
  %tobool = icmp ne i32 %1, 0, !dbg !425
  %6 = icmp eq i8* null, %5, !dbg !427
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !427

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 90397344, i32 24, i32 3, i32 1213), !dbg !427
  br label %entry.split.split.split.split, !dbg !427

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !427

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 90394688), !dbg !428
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !428
  call void @__schedule__(i32 97, i32 1214, i32 3, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !428
  %8 = load i32, i32* @nowayout, align 4, !dbg !428
  %9 = icmp eq i8* null, %7, !dbg !428
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !428

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !428
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !428
  br label %if.then.split.split, !dbg !428

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !428
  %tobool1 = icmp ne i32 %8, 0, !dbg !428
  %13 = icmp eq i8* null, %12, !dbg !431
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !431

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 90397872, i32 25, i32 3, i32 1214), !dbg !431
  br label %if.then.split.split.split.split, !dbg !431

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !431

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 90394768), !dbg !432
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !432
  call void @__schedule__(i32 98, i32 1219, i32 3, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !432
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !432
  %16 = icmp eq i8* null, %14, !dbg !432
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !432

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !432
  br label %if.then2.split.split, !dbg !432

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !432
  %conv = sext i8 %15 to i32, !dbg !432
  %19 = icmp eq i8* null, %18, !dbg !435
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !435

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !435
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !435
  br label %if.then2.split.split.split.split, !dbg !435

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !435
  %cmp = icmp ne i32 %conv, 86, !dbg !435
  %23 = icmp eq i8* null, %22, !dbg !436
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !436

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 90398560, i32 26, i32 3, i32 1219), !dbg !436
  br label %if.then2.split.split.split.split.split.split, !dbg !436

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !436

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90394848), !dbg !437
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !437
  call void @__schedule__(i32 99, i32 1220, i32 3, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !437
  store i32 0, i32* @expect_close, align 4, !dbg !437
  br label %if.end, !dbg !439

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 90394928), !dbg !440
  br label %if.end5, !dbg !440

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 90395008), !dbg !441
  br label %if.end6, !dbg !441

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 90395088), !dbg !442
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !442
  call void @__schedule__(i32 100, i32 1226, i32 3, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !442
  %25 = load i32, i32* @expect_close, align 4, !dbg !442
  %26 = icmp eq i8* null, %24, !dbg !444
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !444

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !444
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !444
  br label %if.end6.split.split, !dbg !444

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !444
  %cmp7 = icmp ne i32 %25, 42, !dbg !444
  %30 = icmp eq i8* null, %29, !dbg !445
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !445

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 90399808, i32 27, i32 3, i32 1226), !dbg !445
  br label %if.end6.split.split.split.split, !dbg !445

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !445

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 90395168), !dbg !446
  call void @_sym_notify_call(i64 90400096), !dbg !446
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !446
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !446
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !446
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !446
  call void @__dd4av_assert_fail__(i32 1227, i32 3), !dbg !446
  call void @_sym_notify_ret(i64 90400096), !dbg !446
  unreachable, !dbg !446

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 90395248)
  br label %if.end10

if.end10:                                         ; preds = %if.else
  call void @_sym_notify_basic_block(i64 90395328), !dbg !450
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !450
  call void @__schedule__(i32 101, i32 1232, i32 3, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !450
  store i32 0, i32* @expect_close, align 4, !dbg !450
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !451
  call void @__schedule__(i32 102, i32 1234, i32 3, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !451
  %32 = load i32, i32* @cnt1, align 4, !dbg !451
  %33 = icmp eq i8* null, %31, !dbg !451
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !451

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !451
  %35 = call i8* @_sym_build_add(i8* %31, i8* %34), !dbg !451
  br label %if.end10.split.split, !dbg !451

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !451
  %inc = add nsw i32 %32, 1, !dbg !451
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %36, i1 true), !dbg !451
  call void @__schedule__(i32 103, i32 1234, i32 3, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !451
  store i32 %inc, i32* @cnt1, align 4, !dbg !451
  call void @__schedule__(i32 -1, i32 1237, i32 3, i32 3, i8* null, i32 -1), !dbg !452
  ret void, !dbg !452
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer5(i8* %unused) #0 !dbg !453 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !456, metadata !DIExpression()), !dbg !457
  call void @wdtpci_write(i32 0), !dbg !458
  ret i8* null, !dbg !459
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer6(i8* %unused) #0 !dbg !460 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !461, metadata !DIExpression()), !dbg !462
  call void @wdtpci_write(i32 0), !dbg !463
  ret i8* null, !dbg !464
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer7(i8* %unused) #0 !dbg !465 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !466, metadata !DIExpression()), !dbg !467
  call void @wdtpci_write(i32 0), !dbg !468
  ret i8* null, !dbg !469
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer8(i8* %unused) #0 !dbg !470 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !471, metadata !DIExpression()), !dbg !472
  call void @wdtpci_write(i32 0), !dbg !473
  ret i8* null, !dbg !474
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer9(i8* %unused) #0 !dbg !475 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !476, metadata !DIExpression()), !dbg !477
  call void @wdtpci_write(i32 0), !dbg !478
  ret i8* null, !dbg !479
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer10(i8* %unused) #0 !dbg !480 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !481, metadata !DIExpression()), !dbg !482
  call void @wdtpci_write(i32 0), !dbg !483
  ret i8* null, !dbg !484
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer11(i8* %unused) #0 !dbg !485 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !486, metadata !DIExpression()), !dbg !487
  call void @wdtpci_write(i32 0), !dbg !488
  ret i8* null, !dbg !489
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer12(i8* %unused) #0 !dbg !490 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !491, metadata !DIExpression()), !dbg !492
  call void @wdtpci_write(i32 0), !dbg !493
  ret i8* null, !dbg !494
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer13(i8* %unused) #0 !dbg !495 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !496, metadata !DIExpression()), !dbg !497
  call void @wdtpci_write(i32 0), !dbg !498
  ret i8* null, !dbg !499
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer14(i8* %unused) #0 !dbg !500 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !501, metadata !DIExpression()), !dbg !502
  call void @wdtpci_write(i32 0), !dbg !503
  ret i8* null, !dbg !504
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer15(i8* %unused) #0 !dbg !505 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !506, metadata !DIExpression()), !dbg !507
  call void @wdtpci_write(i32 0), !dbg !508
  ret i8* null, !dbg !509
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer16(i8* %unused) #0 !dbg !510 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !511, metadata !DIExpression()), !dbg !512
  call void @wdtpci_write(i32 0), !dbg !513
  ret i8* null, !dbg !514
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer17(i8* %unused) #0 !dbg !515 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !516, metadata !DIExpression()), !dbg !517
  call void @wdtpci_write(i32 0), !dbg !518
  ret i8* null, !dbg !519
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer18(i8* %unused) #0 !dbg !520 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !521, metadata !DIExpression()), !dbg !522
  call void @wdtpci_write(i32 0), !dbg !523
  ret i8* null, !dbg !524
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer19(i8* %unused) #0 !dbg !525 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !526, metadata !DIExpression()), !dbg !527
  call void @wdtpci_write(i32 0), !dbg !528
  ret i8* null, !dbg !529
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer20(i8* %unused) #0 !dbg !530 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !531, metadata !DIExpression()), !dbg !532
  call void @wdtpci_write(i32 0), !dbg !533
  ret i8* null, !dbg !534
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer21(i8* %unused) #0 !dbg !535 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !536, metadata !DIExpression()), !dbg !537
  call void @wdtpci_write(i32 0), !dbg !538
  ret i8* null, !dbg !539
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer22(i8* %unused) #0 !dbg !540 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !541, metadata !DIExpression()), !dbg !542
  call void @wdtpci_write(i32 0), !dbg !543
  ret i8* null, !dbg !544
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer23(i8* %unused) #0 !dbg !545 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !546, metadata !DIExpression()), !dbg !547
  call void @wdtpci_write(i32 0), !dbg !548
  ret i8* null, !dbg !549
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer24(i8* %unused) #0 !dbg !550 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !551, metadata !DIExpression()), !dbg !552
  call void @wdtpci_write(i32 0), !dbg !553
  ret i8* null, !dbg !554
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer25(i8* %unused) #0 !dbg !555 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !556, metadata !DIExpression()), !dbg !557
  call void @wdtpci_write(i32 0), !dbg !558
  ret i8* null, !dbg !559
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer26(i8* %unused) #0 !dbg !560 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !561, metadata !DIExpression()), !dbg !562
  call void @wdtpci_write(i32 0), !dbg !563
  ret i8* null, !dbg !564
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer27(i8* %unused) #0 !dbg !565 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !566, metadata !DIExpression()), !dbg !567
  call void @wdtpci_write(i32 0), !dbg !568
  ret i8* null, !dbg !569
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer28(i8* %unused) #0 !dbg !570 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !571, metadata !DIExpression()), !dbg !572
  call void @wdtpci_write(i32 0), !dbg !573
  ret i8* null, !dbg !574
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer29(i8* %unused) #0 !dbg !575 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !576, metadata !DIExpression()), !dbg !577
  call void @wdtpci_write(i32 0), !dbg !578
  ret i8* null, !dbg !579
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !580 {
entry:
  call void @_sym_notify_basic_block(i64 90451456), !dbg !581
  ret void, !dbg !581
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !582 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  ret i32 0, !dbg !585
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
  store i32 60, i32* @heartbeat, align 4
  store i32 0, i32* @nowayout, align 4
  store i32 0, i32* @wdtpci_lock, align 4
  store i8 0, i8* @wdt_dc_port, align 1
  store i32 0, i32* @expect_close, align 4
  store i8 0, i8* @wdtpci_write_buf, align 1
  store i32 0, i32* @open_sem, align 4
  store i32 0, i32* @count, align 4
  store i32 0, i32* @cnt8, align 4
  store i32 0, i32* @cnt5, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt6, align 4
  store i32 0, i32* @cnt7, align 4
  store i32 0, i32* @cnt1, align 4
  store i64 0, i64* @jiffies, align 8
  store i32 0, i32* @dev_count, align 4
  store i32 0, i32* @io, align 4
  store i32 0, i32* @irq, align 4
  store i32 0, i32* @wd_heartbeat, align 4
  store i32 0, i32* @buf, align 4
  ret void
}

declare void @__dd4av_assert_fail__(i32, i32)

declare void @__schedule__(i32, i32, i32, i32, i8*, i32)

attributes #0 = { noinline nounwind optnone uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { noreturn nounwind "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { argmemonly nofree nosync nounwind willreturn }
attributes #4 = { nounwind }
attributes #5 = { noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!54, !55, !56}
!llvm.ident = !{!57}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "heartbeat", scope: !2, file: !3, line: 224, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "wdt_pci_3.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AS_NI/wdt_pci_3")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!8 = !{!0, !9, !12, !14, !16, !19, !21, !24, !26, !28, !30, !32, !34, !36, !38, !40, !42, !44, !46, !48, !50, !52}
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "nowayout", scope: !2, file: !3, line: 230, type: !11, isLocal: false, isDefinition: true)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(name: "wdtpci_write_buf", scope: !2, file: !3, line: 121, type: !6, isLocal: false, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(name: "wdt_dc_port", scope: !2, file: !3, line: 124, type: !6, isLocal: false, isDefinition: true)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression())
!17 = distinct !DIGlobalVariable(name: "jiffies", scope: !2, file: !3, line: 127, type: !18, isLocal: false, isDefinition: true)
!18 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "dev_count", scope: !2, file: !3, line: 210, type: !11, isLocal: false, isDefinition: true)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(name: "open_sem", scope: !2, file: !3, line: 213, type: !23, isLocal: false, isDefinition: true)
!23 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "wdtpci_lock", scope: !2, file: !3, line: 215, type: !11, isLocal: false, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(name: "expect_close", scope: !2, file: !3, line: 216, type: !11, isLocal: false, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(name: "io", scope: !2, file: !3, line: 218, type: !11, isLocal: false, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(name: "irq", scope: !2, file: !3, line: 219, type: !11, isLocal: false, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(name: "wd_heartbeat", scope: !2, file: !3, line: 225, type: !11, isLocal: false, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 970, type: !11, isLocal: false, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 970, type: !11, isLocal: false, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 970, type: !11, isLocal: false, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "cnt4", scope: !2, file: !3, line: 970, type: !11, isLocal: false, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "cnt5", scope: !2, file: !3, line: 970, type: !11, isLocal: false, isDefinition: true)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "cnt6", scope: !2, file: !3, line: 970, type: !11, isLocal: false, isDefinition: true)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(name: "cnt7", scope: !2, file: !3, line: 970, type: !11, isLocal: false, isDefinition: true)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(name: "cnt8", scope: !2, file: !3, line: 970, type: !11, isLocal: false, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(name: "count", scope: !2, file: !3, line: 971, type: !11, isLocal: false, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "buf", scope: !2, file: !3, line: 972, type: !11, isLocal: false, isDefinition: true)
!54 = !{i32 7, !"Dwarf Version", i32 4}
!55 = !{i32 2, !"Debug Info Version", i32 3}
!56 = !{i32 1, !"wchar_size", i32 4}
!57 = !{!"clang version 12.0.1"}
!58 = distinct !DISubprogram(name: "spin_lock", scope: !3, file: !3, line: 144, type: !59, scopeLine: 144, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!59 = !DISubroutineType(types: !60)
!60 = !{null, !11}
!61 = !DILocalVariable(name: "l", arg: 1, scope: !58, file: !3, line: 144, type: !11)
!62 = !DILocation(line: 144, column: 20, scope: !58)
!63 = !DILocation(line: 145, column: 3, scope: !58)
!64 = !DILocation(line: 146, column: 5, scope: !65)
!65 = distinct !DILexicalBlock(scope: !58, file: !3, line: 145, column: 6)
!66 = !DILocation(line: 146, column: 12, scope: !65)
!67 = distinct !{!67, !64, !68, !69}
!68 = !DILocation(line: 148, column: 5, scope: !65)
!69 = !{!"llvm.loop.mustprogress"}
!70 = !DILocation(line: 149, column: 3, scope: !65)
!71 = !DILocation(line: 150, column: 1, scope: !58)
!72 = distinct !DISubprogram(name: "spin_unlock", scope: !3, file: !3, line: 151, type: !59, scopeLine: 151, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!73 = !DILocalVariable(name: "l", arg: 1, scope: !72, file: !3, line: 151, type: !11)
!74 = !DILocation(line: 151, column: 22, scope: !72)
!75 = !DILocation(line: 152, column: 3, scope: !72)
!76 = !DILocation(line: 153, column: 7, scope: !77)
!77 = distinct !DILexicalBlock(scope: !72, file: !3, line: 152, column: 6)
!78 = !DILocation(line: 154, column: 3, scope: !77)
!79 = !DILocation(line: 155, column: 1, scope: !72)
!80 = distinct !DISubprogram(name: "outb", scope: !3, file: !3, line: 157, type: !81, scopeLine: 157, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!81 = !DISubroutineType(types: !82)
!82 = !{null, !11, !11}
!83 = !DILocalVariable(name: "v", arg: 1, scope: !80, file: !3, line: 157, type: !11)
!84 = !DILocation(line: 157, column: 15, scope: !80)
!85 = !DILocalVariable(name: "l", arg: 2, scope: !80, file: !3, line: 157, type: !11)
!86 = !DILocation(line: 157, column: 22, scope: !80)
!87 = !DILocation(line: 158, column: 3, scope: !80)
!88 = !DILocation(line: 159, column: 9, scope: !89)
!89 = distinct !DILexicalBlock(scope: !80, file: !3, line: 158, column: 6)
!90 = !DILocation(line: 159, column: 7, scope: !89)
!91 = !DILocation(line: 160, column: 3, scope: !89)
!92 = !DILocation(line: 161, column: 1, scope: !80)
!93 = distinct !DISubprogram(name: "udelay", scope: !3, file: !3, line: 167, type: !59, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!94 = !DILocalVariable(name: "t", arg: 1, scope: !93, file: !3, line: 167, type: !11)
!95 = !DILocation(line: 167, column: 17, scope: !93)
!96 = !DILocation(line: 168, column: 2, scope: !93)
!97 = !DILocation(line: 170, column: 3, scope: !98)
!98 = distinct !DILexicalBlock(scope: !93, file: !3, line: 168, column: 5)
!99 = !DILocation(line: 171, column: 1, scope: !93)
!100 = distinct !DISubprogram(name: "clear_bit", scope: !3, file: !3, line: 175, type: !81, scopeLine: 175, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!101 = !DILocalVariable(name: "unused", arg: 1, scope: !100, file: !3, line: 175, type: !11)
!102 = !DILocation(line: 175, column: 20, scope: !100)
!103 = !DILocalVariable(name: "v", arg: 2, scope: !100, file: !3, line: 175, type: !11)
!104 = !DILocation(line: 175, column: 32, scope: !100)
!105 = !DILocation(line: 176, column: 3, scope: !100)
!106 = !DILocation(line: 177, column: 7, scope: !107)
!107 = distinct !DILexicalBlock(scope: !100, file: !3, line: 176, column: 6)
!108 = !DILocation(line: 178, column: 3, scope: !107)
!109 = !DILocation(line: 179, column: 1, scope: !100)
!110 = distinct !DISubprogram(name: "up", scope: !3, file: !3, line: 183, type: !59, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!111 = !DILocalVariable(name: "a", arg: 1, scope: !110, file: !3, line: 183, type: !11)
!112 = !DILocation(line: 183, column: 13, scope: !110)
!113 = !DILocation(line: 184, column: 3, scope: !110)
!114 = !DILocation(line: 184, column: 10, scope: !115)
!115 = distinct !DILexicalBlock(scope: !110, file: !3, line: 184, column: 6)
!116 = !DILocation(line: 185, column: 4, scope: !115)
!117 = !DILocation(line: 186, column: 1, scope: !110)
!118 = distinct !DISubprogram(name: "wdt_ctr_load", scope: !3, file: !3, line: 268, type: !81, scopeLine: 268, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!119 = !DILocalVariable(name: "ctr", arg: 1, scope: !118, file: !3, line: 268, type: !11)
!120 = !DILocation(line: 268, column: 23, scope: !118)
!121 = !DILocalVariable(name: "val", arg: 2, scope: !118, file: !3, line: 268, type: !11)
!122 = !DILocation(line: 268, column: 32, scope: !118)
!123 = !DILocation(line: 269, column: 3, scope: !118)
!124 = !DILocation(line: 271, column: 3, scope: !125)
!125 = distinct !DILexicalBlock(scope: !118, file: !3, line: 269, column: 6)
!126 = !DILocation(line: 272, column: 1, scope: !118)
!127 = distinct !DISubprogram(name: "wdtpci_stop", scope: !3, file: !3, line: 330, type: !128, scopeLine: 330, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!128 = !DISubroutineType(types: !129)
!129 = !{null}
!130 = !DILocation(line: 331, column: 3, scope: !127)
!131 = !DILocation(line: 332, column: 14, scope: !132)
!132 = distinct !DILexicalBlock(scope: !127, file: !3, line: 331, column: 6)
!133 = !DILocation(line: 332, column: 4, scope: !132)
!134 = !DILocation(line: 334, column: 11, scope: !132)
!135 = !DILocation(line: 335, column: 5, scope: !132)
!136 = !DILocation(line: 336, column: 16, scope: !132)
!137 = !DILocation(line: 336, column: 4, scope: !132)
!138 = !DILocation(line: 337, column: 3, scope: !132)
!139 = !DILocation(line: 338, column: 1, scope: !127)
!140 = distinct !DISubprogram(name: "wdtpci_write", scope: !3, file: !3, line: 528, type: !59, scopeLine: 528, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!141 = !DILocalVariable(name: "count", arg: 1, scope: !140, file: !3, line: 528, type: !11)
!142 = !DILocation(line: 528, column: 23, scope: !140)
!143 = !DILocation(line: 529, column: 3, scope: !140)
!144 = !DILocation(line: 530, column: 9, scope: !145)
!145 = distinct !DILexicalBlock(scope: !146, file: !3, line: 530, column: 9)
!146 = distinct !DILexicalBlock(scope: !140, file: !3, line: 529, column: 6)
!147 = !DILocation(line: 530, column: 9, scope: !146)
!148 = !DILocation(line: 531, column: 12, scope: !149)
!149 = distinct !DILexicalBlock(scope: !150, file: !3, line: 531, column: 11)
!150 = distinct !DILexicalBlock(scope: !145, file: !3, line: 530, column: 16)
!151 = !DILocation(line: 531, column: 11, scope: !150)
!152 = !DILocation(line: 534, column: 22, scope: !153)
!153 = distinct !DILexicalBlock(scope: !149, file: !3, line: 531, column: 22)
!154 = !DILocation(line: 536, column: 13, scope: !155)
!155 = distinct !DILexicalBlock(scope: !153, file: !3, line: 536, column: 13)
!156 = !DILocation(line: 536, column: 30, scope: !155)
!157 = !DILocation(line: 536, column: 13, scope: !153)
!158 = !DILocation(line: 537, column: 24, scope: !159)
!159 = distinct !DILexicalBlock(scope: !155, file: !3, line: 536, column: 38)
!160 = !DILocation(line: 538, column: 9, scope: !159)
!161 = !DILocation(line: 539, column: 7, scope: !153)
!162 = !DILocation(line: 540, column: 5, scope: !150)
!163 = !DILocation(line: 541, column: 3, scope: !146)
!164 = !DILocation(line: 542, column: 1, scope: !140)
!165 = distinct !DISubprogram(name: "wdtpci_release", scope: !3, file: !3, line: 663, type: !128, scopeLine: 663, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!166 = !DILocation(line: 664, column: 3, scope: !165)
!167 = !DILocation(line: 665, column: 9, scope: !168)
!168 = distinct !DILexicalBlock(scope: !169, file: !3, line: 665, column: 9)
!169 = distinct !DILexicalBlock(scope: !165, file: !3, line: 664, column: 6)
!170 = !DILocation(line: 665, column: 22, scope: !168)
!171 = !DILocation(line: 665, column: 9, scope: !169)
!172 = !DILocation(line: 666, column: 7, scope: !173)
!173 = distinct !DILexicalBlock(scope: !174, file: !3, line: 666, column: 7)
!174 = distinct !DILexicalBlock(scope: !175, file: !3, line: 666, column: 7)
!175 = distinct !DILexicalBlock(scope: !168, file: !3, line: 665, column: 29)
!176 = !DILocation(line: 669, column: 7, scope: !177)
!177 = distinct !DILexicalBlock(scope: !168, file: !3, line: 667, column: 12)
!178 = !DILocation(line: 671, column: 18, scope: !169)
!179 = !DILocation(line: 672, column: 8, scope: !169)
!180 = !DILocation(line: 672, column: 5, scope: !169)
!181 = !DILocation(line: 673, column: 3, scope: !169)
!182 = !DILocation(line: 674, column: 1, scope: !165)
!183 = distinct !DISubprogram(name: "task_main", scope: !3, file: !3, line: 988, type: !128, scopeLine: 989, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!184 = !DILocation(line: 994, column: 26, scope: !183)
!185 = !DILocation(line: 995, column: 22, scope: !183)
!186 = !DILocation(line: 996, column: 15, scope: !183)
!187 = !DILocation(line: 998, column: 13, scope: !188)
!188 = distinct !DILexicalBlock(scope: !183, file: !3, line: 998, column: 13)
!189 = !DILocation(line: 998, column: 13, scope: !183)
!190 = !DILocation(line: 999, column: 18, scope: !191)
!191 = distinct !DILexicalBlock(scope: !192, file: !3, line: 999, column: 17)
!192 = distinct !DILexicalBlock(scope: !188, file: !3, line: 998, column: 20)
!193 = !DILocation(line: 999, column: 17, scope: !192)
!194 = !DILocation(line: 1004, column: 21, scope: !195)
!195 = distinct !DILexicalBlock(scope: !196, file: !3, line: 1004, column: 21)
!196 = distinct !DILexicalBlock(scope: !191, file: !3, line: 999, column: 28)
!197 = !DILocation(line: 1004, column: 38, scope: !195)
!198 = !DILocation(line: 1004, column: 21, scope: !196)
!199 = !DILocation(line: 1005, column: 34, scope: !200)
!200 = distinct !DILexicalBlock(scope: !195, file: !3, line: 1004, column: 46)
!201 = !DILocation(line: 1006, column: 17, scope: !200)
!202 = !DILocation(line: 1007, column: 13, scope: !196)
!203 = !DILocation(line: 1008, column: 9, scope: !192)
!204 = !DILocation(line: 1011, column: 13, scope: !205)
!205 = distinct !DILexicalBlock(scope: !183, file: !3, line: 1011, column: 13)
!206 = !DILocation(line: 1011, column: 26, scope: !205)
!207 = !DILocation(line: 1011, column: 13, scope: !183)
!208 = !DILocation(line: 1012, column: 13, scope: !209)
!209 = distinct !DILexicalBlock(scope: !210, file: !3, line: 1012, column: 13)
!210 = distinct !DILexicalBlock(scope: !211, file: !3, line: 1012, column: 13)
!211 = distinct !DILexicalBlock(scope: !205, file: !3, line: 1011, column: 33)
!212 = !DILocation(line: 1016, column: 22, scope: !183)
!213 = !DILocation(line: 1018, column: 13, scope: !183)
!214 = !DILocation(line: 1021, column: 1, scope: !183)
!215 = distinct !DISubprogram(name: "isr1", scope: !3, file: !3, line: 1026, type: !128, scopeLine: 1027, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!216 = !DILocation(line: 1032, column: 26, scope: !215)
!217 = !DILocation(line: 1033, column: 22, scope: !215)
!218 = !DILocation(line: 1034, column: 15, scope: !215)
!219 = !DILocation(line: 1036, column: 13, scope: !220)
!220 = distinct !DILexicalBlock(scope: !215, file: !3, line: 1036, column: 13)
!221 = !DILocation(line: 1036, column: 13, scope: !215)
!222 = !DILocation(line: 1037, column: 18, scope: !223)
!223 = distinct !DILexicalBlock(scope: !224, file: !3, line: 1037, column: 17)
!224 = distinct !DILexicalBlock(scope: !220, file: !3, line: 1036, column: 20)
!225 = !DILocation(line: 1037, column: 17, scope: !224)
!226 = !DILocation(line: 1042, column: 21, scope: !227)
!227 = distinct !DILexicalBlock(scope: !228, file: !3, line: 1042, column: 21)
!228 = distinct !DILexicalBlock(scope: !223, file: !3, line: 1037, column: 28)
!229 = !DILocation(line: 1042, column: 38, scope: !227)
!230 = !DILocation(line: 1042, column: 21, scope: !228)
!231 = !DILocation(line: 1043, column: 34, scope: !232)
!232 = distinct !DILexicalBlock(scope: !227, file: !3, line: 1042, column: 46)
!233 = !DILocation(line: 1044, column: 17, scope: !232)
!234 = !DILocation(line: 1045, column: 13, scope: !228)
!235 = !DILocation(line: 1046, column: 9, scope: !224)
!236 = !DILocation(line: 1049, column: 13, scope: !237)
!237 = distinct !DILexicalBlock(scope: !215, file: !3, line: 1049, column: 13)
!238 = !DILocation(line: 1049, column: 26, scope: !237)
!239 = !DILocation(line: 1049, column: 13, scope: !215)
!240 = !DILocation(line: 1050, column: 13, scope: !241)
!241 = distinct !DILexicalBlock(scope: !242, file: !3, line: 1050, column: 13)
!242 = distinct !DILexicalBlock(scope: !243, file: !3, line: 1050, column: 13)
!243 = distinct !DILexicalBlock(scope: !237, file: !3, line: 1049, column: 33)
!244 = !DILocation(line: 1055, column: 22, scope: !215)
!245 = !DILocation(line: 1057, column: 13, scope: !215)
!246 = !DILocation(line: 1070, column: 15, scope: !247, inlinedAt: !248)
!247 = distinct !DISubprogram(name: "writer1_isr", scope: !3, file: !3, line: 1067, type: !59, scopeLine: 1068, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!248 = distinct !DILocation(line: 1060, column: 2, scope: !215)
!249 = !DILocation(line: 1071, column: 22, scope: !247, inlinedAt: !248)
!250 = !DILocation(line: 1073, column: 13, scope: !251, inlinedAt: !248)
!251 = distinct !DILexicalBlock(scope: !247, file: !3, line: 1073, column: 13)
!252 = !DILocation(line: 1073, column: 13, scope: !247, inlinedAt: !248)
!253 = !DILocation(line: 1074, column: 18, scope: !254, inlinedAt: !248)
!254 = distinct !DILexicalBlock(scope: !255, file: !3, line: 1074, column: 17)
!255 = distinct !DILexicalBlock(scope: !251, file: !3, line: 1073, column: 20)
!256 = !DILocation(line: 1074, column: 17, scope: !255, inlinedAt: !248)
!257 = !DILocation(line: 1079, column: 21, scope: !258, inlinedAt: !248)
!258 = distinct !DILexicalBlock(scope: !259, file: !3, line: 1079, column: 21)
!259 = distinct !DILexicalBlock(scope: !254, file: !3, line: 1074, column: 28)
!260 = !DILocation(line: 1079, column: 38, scope: !258, inlinedAt: !248)
!261 = !DILocation(line: 1079, column: 21, scope: !259, inlinedAt: !248)
!262 = !DILocation(line: 1080, column: 34, scope: !263, inlinedAt: !248)
!263 = distinct !DILexicalBlock(scope: !258, file: !3, line: 1079, column: 46)
!264 = !DILocation(line: 1081, column: 17, scope: !263, inlinedAt: !248)
!265 = !DILocation(line: 1082, column: 13, scope: !259, inlinedAt: !248)
!266 = !DILocation(line: 1083, column: 9, scope: !255, inlinedAt: !248)
!267 = !DILocation(line: 1084, column: 13, scope: !247, inlinedAt: !248)
!268 = !DILocation(line: 1087, column: 1, scope: !247, inlinedAt: !248)
!269 = !DILocation(line: 1093, column: 15, scope: !270, inlinedAt: !271)
!270 = distinct !DISubprogram(name: "writer2_isr", scope: !3, file: !3, line: 1090, type: !59, scopeLine: 1091, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!271 = distinct !DILocation(line: 1061, column: 2, scope: !215)
!272 = !DILocation(line: 1094, column: 22, scope: !270, inlinedAt: !271)
!273 = !DILocation(line: 1096, column: 13, scope: !274, inlinedAt: !271)
!274 = distinct !DILexicalBlock(scope: !270, file: !3, line: 1096, column: 13)
!275 = !DILocation(line: 1096, column: 13, scope: !270, inlinedAt: !271)
!276 = !DILocation(line: 1097, column: 18, scope: !277, inlinedAt: !271)
!277 = distinct !DILexicalBlock(scope: !278, file: !3, line: 1097, column: 17)
!278 = distinct !DILexicalBlock(scope: !274, file: !3, line: 1096, column: 20)
!279 = !DILocation(line: 1097, column: 17, scope: !278, inlinedAt: !271)
!280 = !DILocation(line: 1102, column: 21, scope: !281, inlinedAt: !271)
!281 = distinct !DILexicalBlock(scope: !282, file: !3, line: 1102, column: 21)
!282 = distinct !DILexicalBlock(scope: !277, file: !3, line: 1097, column: 28)
!283 = !DILocation(line: 1102, column: 38, scope: !281, inlinedAt: !271)
!284 = !DILocation(line: 1102, column: 21, scope: !282, inlinedAt: !271)
!285 = !DILocation(line: 1103, column: 34, scope: !286, inlinedAt: !271)
!286 = distinct !DILexicalBlock(scope: !281, file: !3, line: 1102, column: 46)
!287 = !DILocation(line: 1104, column: 17, scope: !286, inlinedAt: !271)
!288 = !DILocation(line: 1105, column: 13, scope: !282, inlinedAt: !271)
!289 = !DILocation(line: 1106, column: 9, scope: !278, inlinedAt: !271)
!290 = !DILocation(line: 1107, column: 13, scope: !270, inlinedAt: !271)
!291 = !DILocation(line: 1110, column: 1, scope: !270, inlinedAt: !271)
!292 = !DILocation(line: 1062, column: 1, scope: !215)
!293 = !DILocalVariable(name: "callId", arg: 1, scope: !247, file: !3, line: 1067, type: !11)
!294 = !DILocation(line: 1067, column: 22, scope: !247)
!295 = !DILocation(line: 1070, column: 15, scope: !247)
!296 = !DILocation(line: 1071, column: 22, scope: !247)
!297 = !DILocation(line: 1073, column: 13, scope: !251)
!298 = !DILocation(line: 1073, column: 13, scope: !247)
!299 = !DILocation(line: 1074, column: 18, scope: !254)
!300 = !DILocation(line: 1074, column: 17, scope: !255)
!301 = !DILocation(line: 1079, column: 21, scope: !258)
!302 = !DILocation(line: 1079, column: 38, scope: !258)
!303 = !DILocation(line: 1079, column: 21, scope: !259)
!304 = !DILocation(line: 1080, column: 34, scope: !263)
!305 = !DILocation(line: 1081, column: 17, scope: !263)
!306 = !DILocation(line: 1082, column: 13, scope: !259)
!307 = !DILocation(line: 1083, column: 9, scope: !255)
!308 = !DILocation(line: 1084, column: 13, scope: !247)
!309 = !DILocation(line: 1087, column: 1, scope: !247)
!310 = !DILocalVariable(name: "callId", arg: 1, scope: !270, file: !3, line: 1090, type: !11)
!311 = !DILocation(line: 1090, column: 22, scope: !270)
!312 = !DILocation(line: 1093, column: 15, scope: !270)
!313 = !DILocation(line: 1094, column: 22, scope: !270)
!314 = !DILocation(line: 1096, column: 13, scope: !274)
!315 = !DILocation(line: 1096, column: 13, scope: !270)
!316 = !DILocation(line: 1097, column: 18, scope: !277)
!317 = !DILocation(line: 1097, column: 17, scope: !278)
!318 = !DILocation(line: 1102, column: 21, scope: !281)
!319 = !DILocation(line: 1102, column: 38, scope: !281)
!320 = !DILocation(line: 1102, column: 21, scope: !282)
!321 = !DILocation(line: 1103, column: 34, scope: !286)
!322 = !DILocation(line: 1104, column: 17, scope: !286)
!323 = !DILocation(line: 1105, column: 13, scope: !282)
!324 = !DILocation(line: 1106, column: 9, scope: !278)
!325 = !DILocation(line: 1107, column: 13, scope: !270)
!326 = !DILocation(line: 1110, column: 1, scope: !270)
!327 = distinct !DISubprogram(name: "isr2", scope: !3, file: !3, line: 1114, type: !128, scopeLine: 1115, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!328 = !DILocation(line: 1120, column: 26, scope: !327)
!329 = !DILocation(line: 1121, column: 22, scope: !327)
!330 = !DILocation(line: 1122, column: 15, scope: !327)
!331 = !DILocation(line: 1124, column: 13, scope: !332)
!332 = distinct !DILexicalBlock(scope: !327, file: !3, line: 1124, column: 13)
!333 = !DILocation(line: 1124, column: 13, scope: !327)
!334 = !DILocation(line: 1125, column: 18, scope: !335)
!335 = distinct !DILexicalBlock(scope: !336, file: !3, line: 1125, column: 17)
!336 = distinct !DILexicalBlock(scope: !332, file: !3, line: 1124, column: 20)
!337 = !DILocation(line: 1125, column: 17, scope: !336)
!338 = !DILocation(line: 1130, column: 21, scope: !339)
!339 = distinct !DILexicalBlock(scope: !340, file: !3, line: 1130, column: 21)
!340 = distinct !DILexicalBlock(scope: !335, file: !3, line: 1125, column: 28)
!341 = !DILocation(line: 1130, column: 38, scope: !339)
!342 = !DILocation(line: 1130, column: 21, scope: !340)
!343 = !DILocation(line: 1131, column: 34, scope: !344)
!344 = distinct !DILexicalBlock(scope: !339, file: !3, line: 1130, column: 46)
!345 = !DILocation(line: 1132, column: 17, scope: !344)
!346 = !DILocation(line: 1133, column: 13, scope: !340)
!347 = !DILocation(line: 1134, column: 9, scope: !336)
!348 = !DILocation(line: 1137, column: 13, scope: !349)
!349 = distinct !DILexicalBlock(scope: !327, file: !3, line: 1137, column: 13)
!350 = !DILocation(line: 1137, column: 26, scope: !349)
!351 = !DILocation(line: 1137, column: 13, scope: !327)
!352 = !DILocation(line: 1138, column: 13, scope: !353)
!353 = distinct !DILexicalBlock(scope: !354, file: !3, line: 1138, column: 13)
!354 = distinct !DILexicalBlock(scope: !355, file: !3, line: 1138, column: 13)
!355 = distinct !DILexicalBlock(scope: !349, file: !3, line: 1137, column: 33)
!356 = !DILocation(line: 1143, column: 22, scope: !327)
!357 = !DILocation(line: 1145, column: 13, scope: !327)
!358 = !DILocation(line: 1158, column: 15, scope: !359, inlinedAt: !360)
!359 = distinct !DISubprogram(name: "writer3_isr", scope: !3, file: !3, line: 1155, type: !59, scopeLine: 1156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!360 = distinct !DILocation(line: 1147, column: 2, scope: !327)
!361 = !DILocation(line: 1159, column: 22, scope: !359, inlinedAt: !360)
!362 = !DILocation(line: 1161, column: 13, scope: !363, inlinedAt: !360)
!363 = distinct !DILexicalBlock(scope: !359, file: !3, line: 1161, column: 13)
!364 = !DILocation(line: 1161, column: 13, scope: !359, inlinedAt: !360)
!365 = !DILocation(line: 1162, column: 18, scope: !366, inlinedAt: !360)
!366 = distinct !DILexicalBlock(scope: !367, file: !3, line: 1162, column: 17)
!367 = distinct !DILexicalBlock(scope: !363, file: !3, line: 1161, column: 20)
!368 = !DILocation(line: 1162, column: 17, scope: !367, inlinedAt: !360)
!369 = !DILocation(line: 1167, column: 21, scope: !370, inlinedAt: !360)
!370 = distinct !DILexicalBlock(scope: !371, file: !3, line: 1167, column: 21)
!371 = distinct !DILexicalBlock(scope: !366, file: !3, line: 1162, column: 28)
!372 = !DILocation(line: 1167, column: 38, scope: !370, inlinedAt: !360)
!373 = !DILocation(line: 1167, column: 21, scope: !371, inlinedAt: !360)
!374 = !DILocation(line: 1168, column: 34, scope: !375, inlinedAt: !360)
!375 = distinct !DILexicalBlock(scope: !370, file: !3, line: 1167, column: 46)
!376 = !DILocation(line: 1169, column: 17, scope: !375, inlinedAt: !360)
!377 = !DILocation(line: 1170, column: 13, scope: !371, inlinedAt: !360)
!378 = !DILocation(line: 1171, column: 9, scope: !367, inlinedAt: !360)
!379 = !DILocation(line: 1172, column: 13, scope: !359, inlinedAt: !360)
!380 = !DILocation(line: 1175, column: 1, scope: !359, inlinedAt: !360)
!381 = !DILocation(line: 1148, column: 5, scope: !327)
!382 = !DILocalVariable(name: "callId", arg: 1, scope: !359, file: !3, line: 1155, type: !11)
!383 = !DILocation(line: 1155, column: 22, scope: !359)
!384 = !DILocation(line: 1158, column: 15, scope: !359)
!385 = !DILocation(line: 1159, column: 22, scope: !359)
!386 = !DILocation(line: 1161, column: 13, scope: !363)
!387 = !DILocation(line: 1161, column: 13, scope: !359)
!388 = !DILocation(line: 1162, column: 18, scope: !366)
!389 = !DILocation(line: 1162, column: 17, scope: !367)
!390 = !DILocation(line: 1167, column: 21, scope: !370)
!391 = !DILocation(line: 1167, column: 38, scope: !370)
!392 = !DILocation(line: 1167, column: 21, scope: !371)
!393 = !DILocation(line: 1168, column: 34, scope: !375)
!394 = !DILocation(line: 1169, column: 17, scope: !375)
!395 = !DILocation(line: 1170, column: 13, scope: !371)
!396 = !DILocation(line: 1171, column: 9, scope: !367)
!397 = !DILocation(line: 1172, column: 13, scope: !359)
!398 = !DILocation(line: 1175, column: 1, scope: !359)
!399 = distinct !DISubprogram(name: "isr3", scope: !3, file: !3, line: 1179, type: !128, scopeLine: 1180, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!400 = !DILocation(line: 1182, column: 15, scope: !399)
!401 = !DILocation(line: 1183, column: 22, scope: !399)
!402 = !DILocation(line: 1185, column: 13, scope: !403)
!403 = distinct !DILexicalBlock(scope: !399, file: !3, line: 1185, column: 13)
!404 = !DILocation(line: 1185, column: 13, scope: !399)
!405 = !DILocation(line: 1186, column: 18, scope: !406)
!406 = distinct !DILexicalBlock(scope: !407, file: !3, line: 1186, column: 17)
!407 = distinct !DILexicalBlock(scope: !403, file: !3, line: 1185, column: 20)
!408 = !DILocation(line: 1186, column: 17, scope: !407)
!409 = !DILocation(line: 1191, column: 21, scope: !410)
!410 = distinct !DILexicalBlock(scope: !411, file: !3, line: 1191, column: 21)
!411 = distinct !DILexicalBlock(scope: !406, file: !3, line: 1186, column: 28)
!412 = !DILocation(line: 1191, column: 38, scope: !410)
!413 = !DILocation(line: 1191, column: 21, scope: !411)
!414 = !DILocation(line: 1192, column: 34, scope: !415)
!415 = distinct !DILexicalBlock(scope: !410, file: !3, line: 1191, column: 46)
!416 = !DILocation(line: 1193, column: 17, scope: !415)
!417 = !DILocation(line: 1194, column: 13, scope: !411)
!418 = !DILocation(line: 1195, column: 9, scope: !407)
!419 = !DILocation(line: 1196, column: 13, scope: !399)
!420 = !DILocation(line: 1199, column: 1, scope: !399)
!421 = distinct !DISubprogram(name: "isr4", scope: !3, file: !3, line: 1203, type: !128, scopeLine: 1204, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!422 = !DILocation(line: 1209, column: 26, scope: !421)
!423 = !DILocation(line: 1210, column: 22, scope: !421)
!424 = !DILocation(line: 1211, column: 15, scope: !421)
!425 = !DILocation(line: 1213, column: 13, scope: !426)
!426 = distinct !DILexicalBlock(scope: !421, file: !3, line: 1213, column: 13)
!427 = !DILocation(line: 1213, column: 13, scope: !421)
!428 = !DILocation(line: 1214, column: 18, scope: !429)
!429 = distinct !DILexicalBlock(scope: !430, file: !3, line: 1214, column: 17)
!430 = distinct !DILexicalBlock(scope: !426, file: !3, line: 1213, column: 20)
!431 = !DILocation(line: 1214, column: 17, scope: !430)
!432 = !DILocation(line: 1219, column: 21, scope: !433)
!433 = distinct !DILexicalBlock(scope: !434, file: !3, line: 1219, column: 21)
!434 = distinct !DILexicalBlock(scope: !429, file: !3, line: 1214, column: 28)
!435 = !DILocation(line: 1219, column: 38, scope: !433)
!436 = !DILocation(line: 1219, column: 21, scope: !434)
!437 = !DILocation(line: 1220, column: 34, scope: !438)
!438 = distinct !DILexicalBlock(scope: !433, file: !3, line: 1219, column: 46)
!439 = !DILocation(line: 1221, column: 17, scope: !438)
!440 = !DILocation(line: 1222, column: 13, scope: !434)
!441 = !DILocation(line: 1223, column: 9, scope: !430)
!442 = !DILocation(line: 1226, column: 13, scope: !443)
!443 = distinct !DILexicalBlock(scope: !421, file: !3, line: 1226, column: 13)
!444 = !DILocation(line: 1226, column: 26, scope: !443)
!445 = !DILocation(line: 1226, column: 13, scope: !421)
!446 = !DILocation(line: 1227, column: 13, scope: !447)
!447 = distinct !DILexicalBlock(scope: !448, file: !3, line: 1227, column: 13)
!448 = distinct !DILexicalBlock(scope: !449, file: !3, line: 1227, column: 13)
!449 = distinct !DILexicalBlock(scope: !443, file: !3, line: 1226, column: 33)
!450 = !DILocation(line: 1232, column: 22, scope: !421)
!451 = !DILocation(line: 1234, column: 13, scope: !421)
!452 = !DILocation(line: 1237, column: 1, scope: !421)
!453 = distinct !DISubprogram(name: "writer5", scope: !3, file: !3, line: 1240, type: !454, scopeLine: 1240, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!454 = !DISubroutineType(types: !455)
!455 = !{!7, !7}
!456 = !DILocalVariable(name: "unused", arg: 1, scope: !453, file: !3, line: 1240, type: !7)
!457 = !DILocation(line: 1240, column: 21, scope: !453)
!458 = !DILocation(line: 1241, column: 3, scope: !453)
!459 = !DILocation(line: 1242, column: 3, scope: !453)
!460 = distinct !DISubprogram(name: "writer6", scope: !3, file: !3, line: 1245, type: !454, scopeLine: 1245, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!461 = !DILocalVariable(name: "unused", arg: 1, scope: !460, file: !3, line: 1245, type: !7)
!462 = !DILocation(line: 1245, column: 21, scope: !460)
!463 = !DILocation(line: 1246, column: 3, scope: !460)
!464 = !DILocation(line: 1247, column: 3, scope: !460)
!465 = distinct !DISubprogram(name: "writer7", scope: !3, file: !3, line: 1250, type: !454, scopeLine: 1250, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!466 = !DILocalVariable(name: "unused", arg: 1, scope: !465, file: !3, line: 1250, type: !7)
!467 = !DILocation(line: 1250, column: 21, scope: !465)
!468 = !DILocation(line: 1251, column: 3, scope: !465)
!469 = !DILocation(line: 1252, column: 3, scope: !465)
!470 = distinct !DISubprogram(name: "writer8", scope: !3, file: !3, line: 1255, type: !454, scopeLine: 1255, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!471 = !DILocalVariable(name: "unused", arg: 1, scope: !470, file: !3, line: 1255, type: !7)
!472 = !DILocation(line: 1255, column: 21, scope: !470)
!473 = !DILocation(line: 1256, column: 3, scope: !470)
!474 = !DILocation(line: 1257, column: 3, scope: !470)
!475 = distinct !DISubprogram(name: "writer9", scope: !3, file: !3, line: 1260, type: !454, scopeLine: 1260, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!476 = !DILocalVariable(name: "unused", arg: 1, scope: !475, file: !3, line: 1260, type: !7)
!477 = !DILocation(line: 1260, column: 21, scope: !475)
!478 = !DILocation(line: 1261, column: 3, scope: !475)
!479 = !DILocation(line: 1262, column: 3, scope: !475)
!480 = distinct !DISubprogram(name: "writer10", scope: !3, file: !3, line: 1265, type: !454, scopeLine: 1265, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!481 = !DILocalVariable(name: "unused", arg: 1, scope: !480, file: !3, line: 1265, type: !7)
!482 = !DILocation(line: 1265, column: 22, scope: !480)
!483 = !DILocation(line: 1266, column: 3, scope: !480)
!484 = !DILocation(line: 1267, column: 3, scope: !480)
!485 = distinct !DISubprogram(name: "writer11", scope: !3, file: !3, line: 1270, type: !454, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!486 = !DILocalVariable(name: "unused", arg: 1, scope: !485, file: !3, line: 1270, type: !7)
!487 = !DILocation(line: 1270, column: 22, scope: !485)
!488 = !DILocation(line: 1271, column: 3, scope: !485)
!489 = !DILocation(line: 1272, column: 3, scope: !485)
!490 = distinct !DISubprogram(name: "writer12", scope: !3, file: !3, line: 1275, type: !454, scopeLine: 1275, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!491 = !DILocalVariable(name: "unused", arg: 1, scope: !490, file: !3, line: 1275, type: !7)
!492 = !DILocation(line: 1275, column: 22, scope: !490)
!493 = !DILocation(line: 1276, column: 3, scope: !490)
!494 = !DILocation(line: 1277, column: 3, scope: !490)
!495 = distinct !DISubprogram(name: "writer13", scope: !3, file: !3, line: 1280, type: !454, scopeLine: 1280, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!496 = !DILocalVariable(name: "unused", arg: 1, scope: !495, file: !3, line: 1280, type: !7)
!497 = !DILocation(line: 1280, column: 22, scope: !495)
!498 = !DILocation(line: 1281, column: 3, scope: !495)
!499 = !DILocation(line: 1282, column: 3, scope: !495)
!500 = distinct !DISubprogram(name: "writer14", scope: !3, file: !3, line: 1285, type: !454, scopeLine: 1285, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!501 = !DILocalVariable(name: "unused", arg: 1, scope: !500, file: !3, line: 1285, type: !7)
!502 = !DILocation(line: 1285, column: 22, scope: !500)
!503 = !DILocation(line: 1286, column: 3, scope: !500)
!504 = !DILocation(line: 1287, column: 3, scope: !500)
!505 = distinct !DISubprogram(name: "writer15", scope: !3, file: !3, line: 1290, type: !454, scopeLine: 1290, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!506 = !DILocalVariable(name: "unused", arg: 1, scope: !505, file: !3, line: 1290, type: !7)
!507 = !DILocation(line: 1290, column: 22, scope: !505)
!508 = !DILocation(line: 1291, column: 3, scope: !505)
!509 = !DILocation(line: 1292, column: 3, scope: !505)
!510 = distinct !DISubprogram(name: "writer16", scope: !3, file: !3, line: 1295, type: !454, scopeLine: 1295, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!511 = !DILocalVariable(name: "unused", arg: 1, scope: !510, file: !3, line: 1295, type: !7)
!512 = !DILocation(line: 1295, column: 22, scope: !510)
!513 = !DILocation(line: 1296, column: 3, scope: !510)
!514 = !DILocation(line: 1297, column: 3, scope: !510)
!515 = distinct !DISubprogram(name: "writer17", scope: !3, file: !3, line: 1300, type: !454, scopeLine: 1300, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!516 = !DILocalVariable(name: "unused", arg: 1, scope: !515, file: !3, line: 1300, type: !7)
!517 = !DILocation(line: 1300, column: 22, scope: !515)
!518 = !DILocation(line: 1301, column: 3, scope: !515)
!519 = !DILocation(line: 1302, column: 3, scope: !515)
!520 = distinct !DISubprogram(name: "writer18", scope: !3, file: !3, line: 1305, type: !454, scopeLine: 1305, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!521 = !DILocalVariable(name: "unused", arg: 1, scope: !520, file: !3, line: 1305, type: !7)
!522 = !DILocation(line: 1305, column: 22, scope: !520)
!523 = !DILocation(line: 1306, column: 3, scope: !520)
!524 = !DILocation(line: 1307, column: 3, scope: !520)
!525 = distinct !DISubprogram(name: "writer19", scope: !3, file: !3, line: 1310, type: !454, scopeLine: 1310, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!526 = !DILocalVariable(name: "unused", arg: 1, scope: !525, file: !3, line: 1310, type: !7)
!527 = !DILocation(line: 1310, column: 22, scope: !525)
!528 = !DILocation(line: 1311, column: 3, scope: !525)
!529 = !DILocation(line: 1312, column: 3, scope: !525)
!530 = distinct !DISubprogram(name: "writer20", scope: !3, file: !3, line: 1315, type: !454, scopeLine: 1315, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!531 = !DILocalVariable(name: "unused", arg: 1, scope: !530, file: !3, line: 1315, type: !7)
!532 = !DILocation(line: 1315, column: 22, scope: !530)
!533 = !DILocation(line: 1316, column: 3, scope: !530)
!534 = !DILocation(line: 1317, column: 3, scope: !530)
!535 = distinct !DISubprogram(name: "writer21", scope: !3, file: !3, line: 1320, type: !454, scopeLine: 1320, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!536 = !DILocalVariable(name: "unused", arg: 1, scope: !535, file: !3, line: 1320, type: !7)
!537 = !DILocation(line: 1320, column: 22, scope: !535)
!538 = !DILocation(line: 1321, column: 3, scope: !535)
!539 = !DILocation(line: 1322, column: 3, scope: !535)
!540 = distinct !DISubprogram(name: "writer22", scope: !3, file: !3, line: 1325, type: !454, scopeLine: 1325, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!541 = !DILocalVariable(name: "unused", arg: 1, scope: !540, file: !3, line: 1325, type: !7)
!542 = !DILocation(line: 1325, column: 22, scope: !540)
!543 = !DILocation(line: 1326, column: 3, scope: !540)
!544 = !DILocation(line: 1327, column: 3, scope: !540)
!545 = distinct !DISubprogram(name: "writer23", scope: !3, file: !3, line: 1330, type: !454, scopeLine: 1330, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!546 = !DILocalVariable(name: "unused", arg: 1, scope: !545, file: !3, line: 1330, type: !7)
!547 = !DILocation(line: 1330, column: 22, scope: !545)
!548 = !DILocation(line: 1331, column: 3, scope: !545)
!549 = !DILocation(line: 1332, column: 3, scope: !545)
!550 = distinct !DISubprogram(name: "writer24", scope: !3, file: !3, line: 1335, type: !454, scopeLine: 1335, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!551 = !DILocalVariable(name: "unused", arg: 1, scope: !550, file: !3, line: 1335, type: !7)
!552 = !DILocation(line: 1335, column: 22, scope: !550)
!553 = !DILocation(line: 1336, column: 3, scope: !550)
!554 = !DILocation(line: 1337, column: 3, scope: !550)
!555 = distinct !DISubprogram(name: "writer25", scope: !3, file: !3, line: 1340, type: !454, scopeLine: 1340, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!556 = !DILocalVariable(name: "unused", arg: 1, scope: !555, file: !3, line: 1340, type: !7)
!557 = !DILocation(line: 1340, column: 22, scope: !555)
!558 = !DILocation(line: 1341, column: 3, scope: !555)
!559 = !DILocation(line: 1342, column: 3, scope: !555)
!560 = distinct !DISubprogram(name: "writer26", scope: !3, file: !3, line: 1345, type: !454, scopeLine: 1345, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!561 = !DILocalVariable(name: "unused", arg: 1, scope: !560, file: !3, line: 1345, type: !7)
!562 = !DILocation(line: 1345, column: 22, scope: !560)
!563 = !DILocation(line: 1346, column: 3, scope: !560)
!564 = !DILocation(line: 1347, column: 3, scope: !560)
!565 = distinct !DISubprogram(name: "writer27", scope: !3, file: !3, line: 1350, type: !454, scopeLine: 1350, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!566 = !DILocalVariable(name: "unused", arg: 1, scope: !565, file: !3, line: 1350, type: !7)
!567 = !DILocation(line: 1350, column: 22, scope: !565)
!568 = !DILocation(line: 1351, column: 3, scope: !565)
!569 = !DILocation(line: 1352, column: 3, scope: !565)
!570 = distinct !DISubprogram(name: "writer28", scope: !3, file: !3, line: 1355, type: !454, scopeLine: 1355, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!571 = !DILocalVariable(name: "unused", arg: 1, scope: !570, file: !3, line: 1355, type: !7)
!572 = !DILocation(line: 1355, column: 22, scope: !570)
!573 = !DILocation(line: 1356, column: 3, scope: !570)
!574 = !DILocation(line: 1357, column: 3, scope: !570)
!575 = distinct !DISubprogram(name: "writer29", scope: !3, file: !3, line: 1360, type: !454, scopeLine: 1360, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!576 = !DILocalVariable(name: "unused", arg: 1, scope: !575, file: !3, line: 1360, type: !7)
!577 = !DILocation(line: 1360, column: 22, scope: !575)
!578 = !DILocation(line: 1361, column: 3, scope: !575)
!579 = !DILocation(line: 1362, column: 3, scope: !575)
!580 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 1364, type: !128, scopeLine: 1364, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!581 = !DILocation(line: 1366, column: 1, scope: !580)
!582 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 1368, type: !583, scopeLine: 1368, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!583 = !DISubroutineType(types: !584)
!584 = !{!11}
!585 = !DILocation(line: 1418, column: 3, scope: !582)
