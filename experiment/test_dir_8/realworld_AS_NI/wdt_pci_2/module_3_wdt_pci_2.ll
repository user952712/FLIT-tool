; ModuleID = 'module_2_wdt_pci_2.ll'
source_filename = "wdt_pci_2.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@heartbeat = dso_local global i32 60, align 4, !dbg !0
@nowayout = dso_local global i32 0, align 4, !dbg !9
@wdtpci_lock = dso_local global i32 0, align 4, !dbg !24
@wdt_dc_port = dso_local global i8 0, align 1, !dbg !14
@expect_close = dso_local global i32 0, align 4, !dbg !26
@wdtpci_write_buf = dso_local global i8 0, align 1, !dbg !12
@open_sem = dso_local global i32 0, align 4, !dbg !21
@count = dso_local global i32 0, align 4, !dbg !46
@.str = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.1 = private unnamed_addr constant [12 x i8] c"wdt_pci_2.c\00", align 1
@__PRETTY_FUNCTION__.task_main = private unnamed_addr constant [17 x i8] c"void task_main()\00", align 1
@cnt5 = dso_local global i32 0, align 4, !dbg !42
@cnt3 = dso_local global i32 0, align 4, !dbg !38
@cnt4 = dso_local global i32 0, align 4, !dbg !40
@cnt6 = dso_local global i32 0, align 4, !dbg !44
@__PRETTY_FUNCTION__.isr2 = private unnamed_addr constant [12 x i8] c"void isr2()\00", align 1
@cnt1 = dso_local global i32 0, align 4, !dbg !34
@__PRETTY_FUNCTION__.closer2_isr = private unnamed_addr constant [22 x i8] c"void closer2_isr(int)\00", align 1
@cnt2 = dso_local global i32 0, align 4, !dbg !36
@jiffies = dso_local global i64 0, align 8, !dbg !16
@dev_count = dso_local global i32 0, align 4, !dbg !19
@io = dso_local global i32 0, align 4, !dbg !28
@irq = dso_local global i32 0, align 4, !dbg !30
@wd_heartbeat = dso_local global i32 0, align 4, !dbg !32
@buf = dso_local global i32 0, align 4, !dbg !48
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [3 x void ()*] [void ()* @isr1, void ()* @isr2, void ()* @task_main]
@__thread_functions__ = constant void ()** getelementptr inbounds ([3 x void ()*], [3 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 3
@__thread_priorities_internal_array = private constant [3 x i32] [i32 1, i32 2, i32 0]
@__thread_priorities__ = constant i32* getelementptr inbounds ([3 x i32], [3 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_lock(i32 %l) #0 !dbg !54 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !57, metadata !DIExpression()), !dbg !58
  br label %do.body, !dbg !59

do.body:                                          ; preds = %entry
  br label %while.cond, !dbg !60

while.cond:                                       ; preds = %while.body, %do.body
  %0 = load i32, i32* %l.addr, align 4, !dbg !62
  %tobool = icmp ne i32 %0, 0, !dbg !60
  br i1 %tobool, label %while.body, label %while.end, !dbg !60

while.body:                                       ; preds = %while.cond
  br label %while.cond, !dbg !60, !llvm.loop !63

while.end:                                        ; preds = %while.cond
  br label %do.end, !dbg !66

do.end:                                           ; preds = %while.end
  ret void, !dbg !67
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_unlock(i32 %l) #0 !dbg !68 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !69, metadata !DIExpression()), !dbg !70
  br label %do.body, !dbg !71

do.body:                                          ; preds = %entry
  store i32 0, i32* %l.addr, align 4, !dbg !72
  br label %do.end, !dbg !74

do.end:                                           ; preds = %do.body
  ret void, !dbg !75
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @outb(i32 %v, i32 %l) #0 !dbg !76 {
entry:
  %v.addr = alloca i32, align 4
  %l.addr = alloca i32, align 4
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !79, metadata !DIExpression()), !dbg !80
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !81, metadata !DIExpression()), !dbg !82
  br label %do.body, !dbg !83

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %v.addr, align 4, !dbg !84
  store i32 %0, i32* %l.addr, align 4, !dbg !86
  br label %do.end, !dbg !87

do.end:                                           ; preds = %do.body
  ret void, !dbg !88
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @udelay(i32 %t) #0 !dbg !89 {
entry:
  %t.addr = alloca i32, align 4
  store i32 %t, i32* %t.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %t.addr, metadata !90, metadata !DIExpression()), !dbg !91
  br label %do.body, !dbg !92

do.body:                                          ; preds = %entry
  br label %do.end, !dbg !93

do.end:                                           ; preds = %do.body
  ret void, !dbg !95
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @clear_bit(i32 %unused, i32 %v) #0 !dbg !96 {
entry:
  %unused.addr = alloca i32, align 4
  %v.addr = alloca i32, align 4
  store i32 %unused, i32* %unused.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %unused.addr, metadata !97, metadata !DIExpression()), !dbg !98
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !99, metadata !DIExpression()), !dbg !100
  br label %do.body, !dbg !101

do.body:                                          ; preds = %entry
  store i32 0, i32* %v.addr, align 4, !dbg !102
  br label %do.end, !dbg !104

do.end:                                           ; preds = %do.body
  ret void, !dbg !105
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @up(i32 %a) #0 !dbg !106 {
entry:
  %a.addr = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !107, metadata !DIExpression()), !dbg !108
  br label %do.body, !dbg !109

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %a.addr, align 4, !dbg !110
  %add = add nsw i32 %0, 1, !dbg !110
  store i32 %add, i32* %a.addr, align 4, !dbg !110
  br label %do.end, !dbg !112

do.end:                                           ; preds = %do.body
  ret void, !dbg !113
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdt_ctr_load(i32 %ctr, i32 %val) #0 !dbg !114 {
entry:
  %ctr.addr = alloca i32, align 4
  %val.addr = alloca i32, align 4
  store i32 %ctr, i32* %ctr.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %ctr.addr, metadata !115, metadata !DIExpression()), !dbg !116
  store i32 %val, i32* %val.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %val.addr, metadata !117, metadata !DIExpression()), !dbg !118
  br label %do.body, !dbg !119

do.body:                                          ; preds = %entry
  br label %do.end, !dbg !120

do.end:                                           ; preds = %do.body
  ret void, !dbg !122
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_stop() #0 !dbg !123 {
entry:
  br label %do.body, !dbg !126

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @wdtpci_lock, align 4, !dbg !127
  call void @spin_lock(i32 %0), !dbg !129
  %1 = load i8, i8* @wdt_dc_port, align 1, !dbg !130
  call void @wdt_ctr_load(i32 2, i32 0), !dbg !131
  %2 = load i32, i32* @wdtpci_lock, align 4, !dbg !132
  call void @spin_unlock(i32 %2), !dbg !133
  br label %do.end, !dbg !134

do.end:                                           ; preds = %do.body
  ret void, !dbg !135
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_write(i32 %count) #0 !dbg !136 {
entry:
  %count.addr = alloca i32, align 4
  store i32 %count, i32* %count.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addr, metadata !137, metadata !DIExpression()), !dbg !138
  br label %do.body, !dbg !139

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %count.addr, align 4, !dbg !140
  %tobool = icmp ne i32 %0, 0, !dbg !140
  br i1 %tobool, label %if.then, label %if.end6, !dbg !143

if.then:                                          ; preds = %do.body
  %1 = load i32, i32* @nowayout, align 4, !dbg !144
  %tobool1 = icmp ne i32 %1, 0, !dbg !144
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !147

if.then2:                                         ; preds = %if.then
  store i32 0, i32* @expect_close, align 4, !dbg !148
  %2 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !150
  %conv = sext i8 %2 to i32, !dbg !150
  %cmp = icmp eq i32 %conv, 86, !dbg !152
  br i1 %cmp, label %if.then4, label %if.end, !dbg !153

if.then4:                                         ; preds = %if.then2
  store i32 42, i32* @expect_close, align 4, !dbg !154
  br label %if.end, !dbg !156

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !157

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !158

if.end6:                                          ; preds = %if.end5, %do.body
  br label %do.end, !dbg !159

do.end:                                           ; preds = %if.end6
  ret void, !dbg !160
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @wdtpci_release() #0 !dbg !161 {
entry:
  br label %do.body, !dbg !162

do.body:                                          ; preds = %entry
  %0 = load i32, i32* @expect_close, align 4, !dbg !163
  %cmp = icmp ne i32 %0, 42, !dbg !166
  br i1 %cmp, label %if.then, label %if.else, !dbg !167

if.then:                                          ; preds = %do.body
  br label %if.end, !dbg !168

if.else:                                          ; preds = %do.body
  call void @wdtpci_stop(), !dbg !170
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  store i32 0, i32* @expect_close, align 4, !dbg !172
  %1 = load i32, i32* @open_sem, align 4, !dbg !173
  call void @up(i32 %1), !dbg !174
  br label %do.end, !dbg !175

do.end:                                           ; preds = %if.end
  ret void, !dbg !176
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_main() #0 !dbg !177 {
entry:
  call void @_sym_notify_basic_block(i64 115705552), !dbg !178
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !178
  call void @__schedule__(i32 21, i32 993, i32 2, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !178
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !178
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !179
  call void @__schedule__(i32 22, i32 994, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !179
  store i32 42, i32* @expect_close, align 4, !dbg !179
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !180
  call void @__schedule__(i32 23, i32 995, i32 2, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !180
  store i32 1, i32* @count, align 4, !dbg !180
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !181
  call void @__schedule__(i32 24, i32 997, i32 2, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !181
  %1 = load i32, i32* @count, align 4, !dbg !181
  %2 = icmp eq i8* null, %0, !dbg !181
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !181

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !181
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !181
  br label %entry.split.split, !dbg !181

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !181
  %tobool = icmp ne i32 %1, 0, !dbg !181
  %6 = icmp eq i8* null, %5, !dbg !183
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !183

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 115709216, i32 0, i32 2, i32 997), !dbg !183
  br label %entry.split.split.split.split, !dbg !183

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !183

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 115706224), !dbg !184
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !184
  call void @__schedule__(i32 25, i32 998, i32 2, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !184
  %8 = load i32, i32* @nowayout, align 4, !dbg !184
  %9 = icmp eq i8* null, %7, !dbg !184
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !184

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !184
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !184
  br label %if.then.split.split, !dbg !184

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !184
  %tobool1 = icmp ne i32 %8, 0, !dbg !184
  %13 = icmp eq i8* null, %12, !dbg !187
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !187

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 115709744, i32 1, i32 2, i32 998), !dbg !187
  br label %if.then.split.split.split.split, !dbg !187

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !187

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 115706304), !dbg !188
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !188
  call void @__schedule__(i32 26, i32 1003, i32 2, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !188
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !188
  %16 = icmp eq i8* null, %14, !dbg !188
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !188

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !188
  br label %if.then2.split.split, !dbg !188

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !188
  %conv = sext i8 %15 to i32, !dbg !188
  %19 = icmp eq i8* null, %18, !dbg !191
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !191

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !191
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !191
  br label %if.then2.split.split.split.split, !dbg !191

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !191
  %cmp = icmp ne i32 %conv, 86, !dbg !191
  %23 = icmp eq i8* null, %22, !dbg !192
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !192

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 115710432, i32 2, i32 2, i32 1003), !dbg !192
  br label %if.then2.split.split.split.split.split.split, !dbg !192

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !192

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115706384), !dbg !193
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !193
  call void @__schedule__(i32 27, i32 1004, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !193
  store i32 0, i32* @expect_close, align 4, !dbg !193
  br label %if.end, !dbg !195

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115706464), !dbg !196
  br label %if.end5, !dbg !196

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 115706544), !dbg !197
  br label %if.end6, !dbg !197

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 115706624), !dbg !198
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !198
  call void @__schedule__(i32 28, i32 1010, i32 2, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !198
  %25 = load i32, i32* @expect_close, align 4, !dbg !198
  %26 = icmp eq i8* null, %24, !dbg !200
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !200

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !200
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !200
  br label %if.end6.split.split, !dbg !200

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !200
  %cmp7 = icmp ne i32 %25, 42, !dbg !200
  %30 = icmp eq i8* null, %29, !dbg !201
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !201

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 115711680, i32 3, i32 2, i32 1010), !dbg !201
  br label %if.end6.split.split.split.split, !dbg !201

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !201

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 115706704), !dbg !202
  call void @_sym_notify_call(i64 115650112), !dbg !202
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !202
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !202
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !202
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !202
  call void @__dd4av_assert_fail__(i32 1011, i32 2), !dbg !202
  call void @_sym_notify_ret(i64 115650112), !dbg !202
  unreachable, !dbg !202

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 115706784)
  br label %if.end10

if.end10:                                         ; preds = %if.else
  call void @_sym_notify_basic_block(i64 115706864), !dbg !206
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !206
  call void @__schedule__(i32 29, i32 1015, i32 2, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !206
  store i32 0, i32* @expect_close, align 4, !dbg !206
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i1 true), !dbg !207
  call void @__schedule__(i32 30, i32 1017, i32 2, i32 0, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !207
  %32 = load i32, i32* @cnt5, align 4, !dbg !207
  %33 = icmp eq i8* null, %31, !dbg !207
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !207

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !207
  %35 = call i8* @_sym_build_add(i8* %31, i8* %34), !dbg !207
  br label %if.end10.split.split, !dbg !207

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !207
  %inc = add nsw i32 %32, 1, !dbg !207
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt5 to i64), i64 4, i8* %36, i1 true), !dbg !207
  call void @__schedule__(i32 31, i32 1017, i32 2, i32 1, i8* bitcast (i32* @cnt5 to i8*), i32 4), !dbg !207
  store i32 %inc, i32* @cnt5, align 4, !dbg !207
  call void @__schedule__(i32 -1, i32 1020, i32 2, i32 3, i8* null, i32 -1), !dbg !208
  ret void, !dbg !208
}

; Function Attrs: noreturn nounwind
declare dso_local void @__assert_fail(i8*, i8*, i32, i8*) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr1() #0 !dbg !209 {
entry:
  call void @_sym_notify_basic_block(i64 115714800)
  %callId.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !210
  call void @__schedule__(i32 32, i32 1027, i32 0, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !210
  store i32 0, i32* @count, align 4, !dbg !210
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !211
  call void @__schedule__(i32 33, i32 1028, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !211
  store i32 0, i32* @expect_close, align 4, !dbg !211
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !212
  call void @__schedule__(i32 34, i32 1030, i32 0, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !212
  %1 = load i32, i32* @count, align 4, !dbg !212
  %2 = icmp eq i8* null, %0, !dbg !212
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !212

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !212
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !212
  br label %entry.split.split, !dbg !212

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !212
  %tobool = icmp ne i32 %1, 0, !dbg !212
  %6 = icmp eq i8* null, %5, !dbg !214
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !214

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 115718016, i32 4, i32 0, i32 1030), !dbg !214
  br label %entry.split.split.split.split, !dbg !214

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !214

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 115716176), !dbg !215
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !215
  call void @__schedule__(i32 35, i32 1031, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !215
  %8 = load i32, i32* @nowayout, align 4, !dbg !215
  %9 = icmp eq i8* null, %7, !dbg !215
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !215

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !215
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !215
  br label %if.then.split.split, !dbg !215

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !215
  %tobool1 = icmp ne i32 %8, 0, !dbg !215
  %13 = icmp eq i8* null, %12, !dbg !218
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !218

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 115718544, i32 5, i32 0, i32 1031), !dbg !218
  br label %if.then.split.split.split.split, !dbg !218

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !218

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 115716256), !dbg !219
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !219
  call void @__schedule__(i32 36, i32 1036, i32 0, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !219
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !219
  %16 = icmp eq i8* null, %14, !dbg !219
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !219

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !219
  br label %if.then2.split.split, !dbg !219

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !219
  %conv = sext i8 %15 to i32, !dbg !219
  %19 = icmp eq i8* null, %18, !dbg !222
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !222

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !222
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !222
  br label %if.then2.split.split.split.split, !dbg !222

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !222
  %cmp = icmp ne i32 %conv, 86, !dbg !222
  %23 = icmp eq i8* null, %22, !dbg !223
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !223

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 115719232, i32 6, i32 0, i32 1036), !dbg !223
  br label %if.then2.split.split.split.split.split.split, !dbg !223

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !223

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115716336), !dbg !224
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !224
  call void @__schedule__(i32 37, i32 1037, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !224
  store i32 0, i32* @expect_close, align 4, !dbg !224
  br label %if.end, !dbg !226

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115716416), !dbg !227
  br label %if.end5, !dbg !227

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 115716496), !dbg !228
  br label %if.end6, !dbg !228

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 115716576), !dbg !229
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !229
  call void @__schedule__(i32 38, i32 1041, i32 0, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !229
  %25 = load i32, i32* @cnt3, align 4, !dbg !229
  %26 = icmp eq i8* null, %24, !dbg !229
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !229

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !229
  %28 = call i8* @_sym_build_add(i8* %24, i8* %27), !dbg !229
  br label %if.end6.split.split, !dbg !229

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !229
  %inc = add nsw i32 %25, 1, !dbg !229
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %29, i1 true), !dbg !229
  call void @__schedule__(i32 39, i32 1041, i32 0, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !229
  store i32 %inc, i32* @cnt3, align 4, !dbg !229
  %30 = bitcast i32* %callId.addr.i to i8*
  %31 = ptrtoint i32* %callId.addr.i to i64
  call void @_sym_write_memory(i64 %31, i64 4, i8* null, i1 true)
  store i32 1, i32* %callId.addr.i, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !230
  call void @__schedule__(i32 40, i32 1051, i32 0, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !230
  store i32 0, i32* @count, align 4, !dbg !230
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !233
  call void @__schedule__(i32 41, i32 1052, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !233
  store i32 0, i32* @expect_close, align 4, !dbg !233
  %32 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !234
  call void @__schedule__(i32 42, i32 1054, i32 0, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !234
  %33 = load i32, i32* @count, align 4, !dbg !234
  %34 = icmp eq i8* null, %32, !dbg !234
  br i1 %34, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !234

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  %35 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !234
  %36 = call i8* @_sym_build_not_equal(i8* %32, i8* %35), !dbg !234
  br label %if.end6.split.split.split.split, !dbg !234

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  %37 = phi i8* [ null, %if.end6.split.split ], [ %36, %if.end6.split.split.split ], !dbg !234
  %tobool.i = icmp ne i32 %33, 0, !dbg !234
  %38 = icmp eq i8* null, %37, !dbg !236
  br i1 %38, label %if.end6.split.split.split.split.split.split, label %if.end6.split.split.split.split.split, !dbg !236

if.end6.split.split.split.split.split:            ; preds = %if.end6.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %37, i1 %tobool.i, i64 115907136, i32 7, i32 0, i32 1054), !dbg !236
  br label %if.end6.split.split.split.split.split.split, !dbg !236

if.end6.split.split.split.split.split.split:      ; preds = %if.end6.split.split.split.split.split, %if.end6.split.split.split.split
  br i1 %tobool.i, label %if.then.i, label %writer2_isr.exit, !dbg !236

if.then.i:                                        ; preds = %if.end6.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115918896), !dbg !237
  %39 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !237
  call void @__schedule__(i32 43, i32 1055, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !237
  %40 = load i32, i32* @nowayout, align 4, !dbg !237
  %41 = icmp eq i8* null, %39, !dbg !237
  br i1 %41, label %if.then.i.split.split, label %if.then.i.split, !dbg !237

if.then.i.split:                                  ; preds = %if.then.i
  %42 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !237
  %43 = call i8* @_sym_build_not_equal(i8* %39, i8* %42), !dbg !237
  br label %if.then.i.split.split, !dbg !237

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %44 = phi i8* [ null, %if.then.i ], [ %43, %if.then.i.split ], !dbg !237
  %tobool1.i = icmp ne i32 %40, 0, !dbg !237
  %45 = icmp eq i8* null, %44, !dbg !240
  br i1 %45, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !240

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %44, i1 %tobool1.i, i64 115918448, i32 8, i32 0, i32 1055), !dbg !240
  br label %if.then.i.split.split.split.split, !dbg !240

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !240

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 115918976), !dbg !241
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !241
  call void @__schedule__(i32 44, i32 1060, i32 0, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !241
  %47 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !241
  %48 = icmp eq i8* null, %46, !dbg !241
  br i1 %48, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !241

if.then2.i.split:                                 ; preds = %if.then2.i
  %49 = call i8* @_sym_build_sext(i8* %46, i8 24), !dbg !241
  br label %if.then2.i.split.split, !dbg !241

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %50 = phi i8* [ null, %if.then2.i ], [ %49, %if.then2.i.split ], !dbg !241
  %conv.i = sext i8 %47 to i32, !dbg !241
  %51 = icmp eq i8* null, %50, !dbg !244
  br i1 %51, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !244

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %52 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !244
  %53 = call i8* @_sym_build_not_equal(i8* %50, i8* %52), !dbg !244
  br label %if.then2.i.split.split.split.split, !dbg !244

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %54 = phi i8* [ null, %if.then2.i.split.split ], [ %53, %if.then2.i.split.split.split ], !dbg !244
  %cmp.i = icmp ne i32 %conv.i, 86, !dbg !244
  %55 = icmp eq i8* null, %54, !dbg !245
  br i1 %55, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !245

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %54, i1 %cmp.i, i64 115920864, i32 9, i32 0, i32 1060), !dbg !245
  br label %if.then2.i.split.split.split.split.split.split, !dbg !245

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !245

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115921456), !dbg !246
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !246
  call void @__schedule__(i32 45, i32 1061, i32 0, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !246
  store i32 0, i32* @expect_close, align 4, !dbg !246
  br label %if.end.i, !dbg !248

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115920976), !dbg !249
  br label %if.end5.i, !dbg !249

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 115921216), !dbg !250
  br label %writer2_isr.exit, !dbg !250

writer2_isr.exit:                                 ; preds = %if.end5.i, %if.end6.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115924272), !dbg !251
  %56 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !251
  call void @__schedule__(i32 46, i32 1065, i32 0, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !251
  %57 = load i32, i32* @cnt4, align 4, !dbg !251
  %58 = icmp eq i8* null, %56, !dbg !251
  br i1 %58, label %writer2_isr.exit.split.split, label %writer2_isr.exit.split, !dbg !251

writer2_isr.exit.split:                           ; preds = %writer2_isr.exit
  %59 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !251
  %60 = call i8* @_sym_build_add(i8* %56, i8* %59), !dbg !251
  br label %writer2_isr.exit.split.split, !dbg !251

writer2_isr.exit.split.split:                     ; preds = %writer2_isr.exit.split, %writer2_isr.exit
  %61 = phi i8* [ null, %writer2_isr.exit ], [ %60, %writer2_isr.exit.split ], !dbg !251
  %inc.i = add nsw i32 %57, 1, !dbg !251
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %61, i1 true), !dbg !251
  call void @__schedule__(i32 47, i32 1065, i32 0, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !251
  store i32 %inc.i, i32* @cnt4, align 4, !dbg !251
  %62 = bitcast i32* %callId.addr.i to i8*, !dbg !252
  call void @__schedule__(i32 -1, i32 1045, i32 0, i32 3, i8* null, i32 -1), !dbg !253
  ret void, !dbg !253
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer2_isr(i32 %callId) #0 !dbg !231 {
entry:
  %callId.addr = alloca i32, align 4
  store i32 %callId, i32* %callId.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %callId.addr, metadata !254, metadata !DIExpression()), !dbg !255
  store i32 0, i32* @count, align 4, !dbg !256
  store i32 0, i32* @expect_close, align 4, !dbg !257
  %0 = load i32, i32* @count, align 4, !dbg !258
  %tobool = icmp ne i32 %0, 0, !dbg !258
  br i1 %tobool, label %if.then, label %if.end6, !dbg !259

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @nowayout, align 4, !dbg !260
  %tobool1 = icmp ne i32 %1, 0, !dbg !260
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !261

if.then2:                                         ; preds = %if.then
  %2 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !262
  %conv = sext i8 %2 to i32, !dbg !262
  %cmp = icmp ne i32 %conv, 86, !dbg !263
  br i1 %cmp, label %if.then4, label %if.end, !dbg !264

if.then4:                                         ; preds = %if.then2
  store i32 0, i32* @expect_close, align 4, !dbg !265
  br label %if.end, !dbg !266

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !267

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !268

if.end6:                                          ; preds = %if.end5, %entry
  %3 = load i32, i32* @cnt4, align 4, !dbg !269
  %inc = add nsw i32 %3, 1, !dbg !269
  store i32 %inc, i32* @cnt4, align 4, !dbg !269
  ret void, !dbg !270
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer3_isr(i32 %callId) #0 !dbg !271 {
entry:
  %callId.addr = alloca i32, align 4
  store i32 %callId, i32* %callId.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %callId.addr, metadata !272, metadata !DIExpression()), !dbg !273
  store i32 0, i32* @count, align 4, !dbg !274
  store i32 0, i32* @expect_close, align 4, !dbg !275
  %0 = load i32, i32* @count, align 4, !dbg !276
  %tobool = icmp ne i32 %0, 0, !dbg !276
  br i1 %tobool, label %if.then, label %if.end6, !dbg !278

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @nowayout, align 4, !dbg !279
  %tobool1 = icmp ne i32 %1, 0, !dbg !279
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !282

if.then2:                                         ; preds = %if.then
  %2 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !283
  %conv = sext i8 %2 to i32, !dbg !283
  %cmp = icmp ne i32 %conv, 86, !dbg !286
  br i1 %cmp, label %if.then4, label %if.end, !dbg !287

if.then4:                                         ; preds = %if.then2
  store i32 0, i32* @expect_close, align 4, !dbg !288
  br label %if.end, !dbg !290

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !291

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !292

if.end6:                                          ; preds = %if.end5, %entry
  %3 = load i32, i32* @cnt6, align 4, !dbg !293
  %inc = add nsw i32 %3, 1, !dbg !293
  store i32 %inc, i32* @cnt6, align 4, !dbg !293
  ret void, !dbg !294
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr2() #0 !dbg !295 {
entry:
  call void @_sym_notify_basic_block(i64 115732752)
  %callId.addr.i1 = alloca i32, align 4
  %callId.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !296
  call void @__schedule__(i32 48, i32 1101, i32 1, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !296
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !296
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !297
  call void @__schedule__(i32 49, i32 1102, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !297
  store i32 42, i32* @expect_close, align 4, !dbg !297
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !298
  call void @__schedule__(i32 50, i32 1103, i32 1, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !298
  store i32 1, i32* @count, align 4, !dbg !298
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !299
  call void @__schedule__(i32 51, i32 1105, i32 1, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !299
  %1 = load i32, i32* @count, align 4, !dbg !299
  %2 = icmp eq i8* null, %0, !dbg !299
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !299

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !299
  %4 = call i8* @_sym_build_not_equal(i8* %0, i8* %3), !dbg !299
  br label %entry.split.split, !dbg !299

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !299
  %tobool = icmp ne i32 %1, 0, !dbg !299
  %6 = icmp eq i8* null, %5, !dbg !301
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !301

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %tobool, i64 115681856, i32 10, i32 1, i32 1105), !dbg !301
  br label %entry.split.split.split.split, !dbg !301

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool, label %if.then, label %if.end6, !dbg !301

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 115679200), !dbg !302
  %7 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !302
  call void @__schedule__(i32 52, i32 1106, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !302
  %8 = load i32, i32* @nowayout, align 4, !dbg !302
  %9 = icmp eq i8* null, %7, !dbg !302
  br i1 %9, label %if.then.split.split, label %if.then.split, !dbg !302

if.then.split:                                    ; preds = %if.then
  %10 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !302
  %11 = call i8* @_sym_build_not_equal(i8* %7, i8* %10), !dbg !302
  br label %if.then.split.split, !dbg !302

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %12 = phi i8* [ null, %if.then ], [ %11, %if.then.split ], !dbg !302
  %tobool1 = icmp ne i32 %8, 0, !dbg !302
  %13 = icmp eq i8* null, %12, !dbg !305
  br i1 %13, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !305

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %12, i1 %tobool1, i64 115682384, i32 11, i32 1, i32 1106), !dbg !305
  br label %if.then.split.split.split.split, !dbg !305

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !305

if.then2:                                         ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 115679280), !dbg !306
  %14 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !306
  call void @__schedule__(i32 53, i32 1111, i32 1, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !306
  %15 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !306
  %16 = icmp eq i8* null, %14, !dbg !306
  br i1 %16, label %if.then2.split.split, label %if.then2.split, !dbg !306

if.then2.split:                                   ; preds = %if.then2
  %17 = call i8* @_sym_build_sext(i8* %14, i8 24), !dbg !306
  br label %if.then2.split.split, !dbg !306

if.then2.split.split:                             ; preds = %if.then2.split, %if.then2
  %18 = phi i8* [ null, %if.then2 ], [ %17, %if.then2.split ], !dbg !306
  %conv = sext i8 %15 to i32, !dbg !306
  %19 = icmp eq i8* null, %18, !dbg !309
  br i1 %19, label %if.then2.split.split.split.split, label %if.then2.split.split.split, !dbg !309

if.then2.split.split.split:                       ; preds = %if.then2.split.split
  %20 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !309
  %21 = call i8* @_sym_build_not_equal(i8* %18, i8* %20), !dbg !309
  br label %if.then2.split.split.split.split, !dbg !309

if.then2.split.split.split.split:                 ; preds = %if.then2.split.split.split, %if.then2.split.split
  %22 = phi i8* [ null, %if.then2.split.split ], [ %21, %if.then2.split.split.split ], !dbg !309
  %cmp = icmp ne i32 %conv, 86, !dbg !309
  %23 = icmp eq i8* null, %22, !dbg !310
  br i1 %23, label %if.then2.split.split.split.split.split.split, label %if.then2.split.split.split.split.split, !dbg !310

if.then2.split.split.split.split.split:           ; preds = %if.then2.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %22, i1 %cmp, i64 115741952, i32 12, i32 1, i32 1111), !dbg !310
  br label %if.then2.split.split.split.split.split.split, !dbg !310

if.then2.split.split.split.split.split.split:     ; preds = %if.then2.split.split.split.split.split, %if.then2.split.split.split.split
  br i1 %cmp, label %if.then4, label %if.end, !dbg !310

if.then4:                                         ; preds = %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115679360), !dbg !311
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !311
  call void @__schedule__(i32 54, i32 1112, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !311
  store i32 0, i32* @expect_close, align 4, !dbg !311
  br label %if.end, !dbg !313

if.end:                                           ; preds = %if.then4, %if.then2.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115679440), !dbg !314
  br label %if.end5, !dbg !314

if.end5:                                          ; preds = %if.end, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 115679520), !dbg !315
  br label %if.end6, !dbg !315

if.end6:                                          ; preds = %if.end5, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 115679600), !dbg !316
  %24 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !316
  call void @__schedule__(i32 55, i32 1118, i32 1, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !316
  %25 = load i32, i32* @expect_close, align 4, !dbg !316
  %26 = icmp eq i8* null, %24, !dbg !318
  br i1 %26, label %if.end6.split.split, label %if.end6.split, !dbg !318

if.end6.split:                                    ; preds = %if.end6
  %27 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !318
  %28 = call i8* @_sym_build_not_equal(i8* %24, i8* %27), !dbg !318
  br label %if.end6.split.split, !dbg !318

if.end6.split.split:                              ; preds = %if.end6.split, %if.end6
  %29 = phi i8* [ null, %if.end6 ], [ %28, %if.end6.split ], !dbg !318
  %cmp7 = icmp ne i32 %25, 42, !dbg !318
  %30 = icmp eq i8* null, %29, !dbg !319
  br i1 %30, label %if.end6.split.split.split.split, label %if.end6.split.split.split, !dbg !319

if.end6.split.split.split:                        ; preds = %if.end6.split.split
  call void @_sym_push_path_constraint_schedule(i8* %29, i1 %cmp7, i64 115743200, i32 13, i32 1, i32 1118), !dbg !319
  br label %if.end6.split.split.split.split, !dbg !319

if.end6.split.split.split.split:                  ; preds = %if.end6.split.split.split, %if.end6.split.split
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !319

if.then9:                                         ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 115679680), !dbg !320
  call void @_sym_notify_call(i64 115743488), !dbg !320
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !320
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !320
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !320
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !320
  call void @__dd4av_assert_fail__(i32 1119, i32 1), !dbg !320
  call void @_sym_notify_ret(i64 115743488), !dbg !320
  unreachable, !dbg !320

if.else:                                          ; preds = %if.end6.split.split.split.split
  call void @_sym_notify_basic_block(i64 115679760)
  br label %if.end10

if.end10:                                         ; preds = %if.else
  call void @_sym_notify_basic_block(i64 115679840), !dbg !324
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !324
  call void @__schedule__(i32 56, i32 1123, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !324
  store i32 0, i32* @expect_close, align 4, !dbg !324
  %31 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !325
  call void @__schedule__(i32 57, i32 1125, i32 1, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !325
  %32 = load i32, i32* @cnt1, align 4, !dbg !325
  %33 = icmp eq i8* null, %31, !dbg !325
  br i1 %33, label %if.end10.split.split, label %if.end10.split, !dbg !325

if.end10.split:                                   ; preds = %if.end10
  %34 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !325
  %35 = call i8* @_sym_build_add(i8* %31, i8* %34), !dbg !325
  br label %if.end10.split.split, !dbg !325

if.end10.split.split:                             ; preds = %if.end10.split, %if.end10
  %36 = phi i8* [ null, %if.end10 ], [ %35, %if.end10.split ], !dbg !325
  %inc = add nsw i32 %32, 1, !dbg !325
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %36, i1 true), !dbg !325
  call void @__schedule__(i32 58, i32 1125, i32 1, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !325
  store i32 %inc, i32* @cnt1, align 4, !dbg !325
  %37 = bitcast i32* %callId.addr.i to i8*
  %38 = ptrtoint i32* %callId.addr.i to i64
  call void @_sym_write_memory(i64 %38, i64 4, i8* null, i1 true)
  store i32 2, i32* %callId.addr.i, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i8* null, i1 true), !dbg !326
  call void @__schedule__(i32 59, i32 1137, i32 1, i32 1, i8* @wdtpci_write_buf, i32 1), !dbg !326
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !326
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !329
  call void @__schedule__(i32 60, i32 1138, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !329
  store i32 42, i32* @expect_close, align 4, !dbg !329
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !330
  call void @__schedule__(i32 61, i32 1139, i32 1, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !330
  store i32 1, i32* @count, align 4, !dbg !330
  %39 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !331
  call void @__schedule__(i32 62, i32 1141, i32 1, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !331
  %40 = load i32, i32* @count, align 4, !dbg !331
  %41 = icmp eq i8* null, %39, !dbg !331
  br i1 %41, label %if.end10.split.split.split.split, label %if.end10.split.split.split, !dbg !331

if.end10.split.split.split:                       ; preds = %if.end10.split.split
  %42 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !331
  %43 = call i8* @_sym_build_not_equal(i8* %39, i8* %42), !dbg !331
  br label %if.end10.split.split.split.split, !dbg !331

if.end10.split.split.split.split:                 ; preds = %if.end10.split.split.split, %if.end10.split.split
  %44 = phi i8* [ null, %if.end10.split.split ], [ %43, %if.end10.split.split.split ], !dbg !331
  %tobool.i = icmp ne i32 %40, 0, !dbg !331
  %45 = icmp eq i8* null, %44, !dbg !333
  br i1 %45, label %if.end10.split.split.split.split.split.split, label %if.end10.split.split.split.split.split, !dbg !333

if.end10.split.split.split.split.split:           ; preds = %if.end10.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %44, i1 %tobool.i, i64 115935232, i32 14, i32 1, i32 1141), !dbg !333
  br label %if.end10.split.split.split.split.split.split, !dbg !333

if.end10.split.split.split.split.split.split:     ; preds = %if.end10.split.split.split.split.split, %if.end10.split.split.split.split
  br i1 %tobool.i, label %if.then.i, label %if.end6.i, !dbg !333

if.then.i:                                        ; preds = %if.end10.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115937200), !dbg !334
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !334
  call void @__schedule__(i32 63, i32 1142, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !334
  %47 = load i32, i32* @nowayout, align 4, !dbg !334
  %48 = icmp eq i8* null, %46, !dbg !334
  br i1 %48, label %if.then.i.split.split, label %if.then.i.split, !dbg !334

if.then.i.split:                                  ; preds = %if.then.i
  %49 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !334
  %50 = call i8* @_sym_build_not_equal(i8* %46, i8* %49), !dbg !334
  br label %if.then.i.split.split, !dbg !334

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %51 = phi i8* [ null, %if.then.i ], [ %50, %if.then.i.split ], !dbg !334
  %tobool1.i = icmp ne i32 %47, 0, !dbg !334
  %52 = icmp eq i8* null, %51, !dbg !337
  br i1 %52, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !337

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %51, i1 %tobool1.i, i64 115937728, i32 15, i32 1, i32 1142), !dbg !337
  br label %if.then.i.split.split.split.split, !dbg !337

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !337

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 115937808), !dbg !338
  %53 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !338
  call void @__schedule__(i32 64, i32 1147, i32 1, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !338
  %54 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !338
  %55 = icmp eq i8* null, %53, !dbg !338
  br i1 %55, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !338

if.then2.i.split:                                 ; preds = %if.then2.i
  %56 = call i8* @_sym_build_sext(i8* %53, i8 24), !dbg !338
  br label %if.then2.i.split.split, !dbg !338

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %57 = phi i8* [ null, %if.then2.i ], [ %56, %if.then2.i.split ], !dbg !338
  %conv.i = sext i8 %54 to i32, !dbg !338
  %58 = icmp eq i8* null, %57, !dbg !341
  br i1 %58, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !341

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %59 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !341
  %60 = call i8* @_sym_build_not_equal(i8* %57, i8* %59), !dbg !341
  br label %if.then2.i.split.split.split.split, !dbg !341

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %61 = phi i8* [ null, %if.then2.i.split.split ], [ %60, %if.then2.i.split.split.split ], !dbg !341
  %cmp.i = icmp ne i32 %conv.i, 86, !dbg !341
  %62 = icmp eq i8* null, %61, !dbg !342
  br i1 %62, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !342

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %61, i1 %cmp.i, i64 115938432, i32 16, i32 1, i32 1147), !dbg !342
  br label %if.then2.i.split.split.split.split.split.split, !dbg !342

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !342

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115938992), !dbg !343
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !343
  call void @__schedule__(i32 65, i32 1148, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !343
  store i32 0, i32* @expect_close, align 4, !dbg !343
  br label %if.end.i, !dbg !345

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115938512), !dbg !346
  br label %if.end5.i, !dbg !346

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 115938752), !dbg !347
  br label %if.end6.i, !dbg !347

if.end6.i:                                        ; preds = %if.end5.i, %if.end10.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115918816), !dbg !348
  %63 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i1 true), !dbg !348
  call void @__schedule__(i32 66, i32 1154, i32 1, i32 0, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !348
  %64 = load i32, i32* @expect_close, align 4, !dbg !348
  %65 = icmp eq i8* null, %63, !dbg !350
  br i1 %65, label %if.end6.i.split.split, label %if.end6.i.split, !dbg !350

if.end6.i.split:                                  ; preds = %if.end6.i
  %66 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !350
  %67 = call i8* @_sym_build_not_equal(i8* %63, i8* %66), !dbg !350
  br label %if.end6.i.split.split, !dbg !350

if.end6.i.split.split:                            ; preds = %if.end6.i.split, %if.end6.i
  %68 = phi i8* [ null, %if.end6.i ], [ %67, %if.end6.i.split ], !dbg !350
  %cmp7.i = icmp ne i32 %64, 42, !dbg !350
  %69 = icmp eq i8* null, %68, !dbg !351
  br i1 %69, label %if.end6.i.split.split.split.split, label %if.end6.i.split.split.split, !dbg !351

if.end6.i.split.split.split:                      ; preds = %if.end6.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %68, i1 %cmp7.i, i64 115935664, i32 17, i32 1, i32 1154), !dbg !351
  br label %if.end6.i.split.split.split.split, !dbg !351

if.end6.i.split.split.split.split:                ; preds = %if.end6.i.split.split.split, %if.end6.i.split.split
  br i1 %cmp7.i, label %if.then9.i, label %closer2_isr.exit, !dbg !351

if.then9.i:                                       ; preds = %if.end6.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 115936736), !dbg !352
  call void @_sym_notify_call(i64 115937024), !dbg !352
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !352
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !352
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !352
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !352
  call void @__dd4av_assert_fail__(i32 1155, i32 1), !dbg !352
  call void @_sym_notify_ret(i64 115937024), !dbg !352
  unreachable, !dbg !352

closer2_isr.exit:                                 ; preds = %if.end6.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 115935984), !dbg !356
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !356
  call void @__schedule__(i32 67, i32 1159, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !356
  store i32 0, i32* @expect_close, align 4, !dbg !356
  %70 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !357
  call void @__schedule__(i32 68, i32 1161, i32 1, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !357
  %71 = load i32, i32* @cnt2, align 4, !dbg !357
  %72 = icmp eq i8* null, %70, !dbg !357
  br i1 %72, label %closer2_isr.exit.split.split, label %closer2_isr.exit.split, !dbg !357

closer2_isr.exit.split:                           ; preds = %closer2_isr.exit
  %73 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !357
  %74 = call i8* @_sym_build_add(i8* %70, i8* %73), !dbg !357
  br label %closer2_isr.exit.split.split, !dbg !357

closer2_isr.exit.split.split:                     ; preds = %closer2_isr.exit.split, %closer2_isr.exit
  %75 = phi i8* [ null, %closer2_isr.exit ], [ %74, %closer2_isr.exit.split ], !dbg !357
  %inc.i = add nsw i32 %71, 1, !dbg !357
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %75, i1 true), !dbg !357
  call void @__schedule__(i32 69, i32 1161, i32 1, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !357
  store i32 %inc.i, i32* @cnt2, align 4, !dbg !357
  %76 = bitcast i32* %callId.addr.i to i8*, !dbg !358
  %77 = bitcast i32* %callId.addr.i1 to i8*
  %78 = ptrtoint i32* %callId.addr.i1 to i64
  call void @_sym_write_memory(i64 %78, i64 4, i8* null, i1 true)
  store i32 2, i32* %callId.addr.i1, align 4
  call void @_sym_write_memory(i64 ptrtoint (i32* @count to i64), i64 4, i8* null, i1 true), !dbg !359
  call void @__schedule__(i32 70, i32 1076, i32 1, i32 1, i8* bitcast (i32* @count to i8*), i32 4), !dbg !359
  store i32 0, i32* @count, align 4, !dbg !359
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !361
  call void @__schedule__(i32 71, i32 1077, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !361
  store i32 0, i32* @expect_close, align 4, !dbg !361
  %79 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @count to i64), i64 4, i1 true), !dbg !362
  call void @__schedule__(i32 72, i32 1079, i32 1, i32 0, i8* bitcast (i32* @count to i8*), i32 4), !dbg !362
  %80 = load i32, i32* @count, align 4, !dbg !362
  %81 = icmp eq i8* null, %79, !dbg !362
  br i1 %81, label %closer2_isr.exit.split.split.split.split, label %closer2_isr.exit.split.split.split, !dbg !362

closer2_isr.exit.split.split.split:               ; preds = %closer2_isr.exit.split.split
  %82 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !362
  %83 = call i8* @_sym_build_not_equal(i8* %79, i8* %82), !dbg !362
  br label %closer2_isr.exit.split.split.split.split, !dbg !362

closer2_isr.exit.split.split.split.split:         ; preds = %closer2_isr.exit.split.split.split, %closer2_isr.exit.split.split
  %84 = phi i8* [ null, %closer2_isr.exit.split.split ], [ %83, %closer2_isr.exit.split.split.split ], !dbg !362
  %tobool.i2 = icmp ne i32 %80, 0, !dbg !362
  %85 = icmp eq i8* null, %84, !dbg !363
  br i1 %85, label %closer2_isr.exit.split.split.split.split.split.split, label %closer2_isr.exit.split.split.split.split.split, !dbg !363

closer2_isr.exit.split.split.split.split.split:   ; preds = %closer2_isr.exit.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %84, i1 %tobool.i2, i64 115701232, i32 18, i32 1, i32 1079), !dbg !363
  br label %closer2_isr.exit.split.split.split.split.split.split, !dbg !363

closer2_isr.exit.split.split.split.split.split.split: ; preds = %closer2_isr.exit.split.split.split.split.split, %closer2_isr.exit.split.split.split.split
  br i1 %tobool.i2, label %if.then.i4, label %writer3_isr.exit, !dbg !363

if.then.i4:                                       ; preds = %closer2_isr.exit.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115701504), !dbg !364
  %86 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !364
  call void @__schedule__(i32 73, i32 1080, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !364
  %87 = load i32, i32* @nowayout, align 4, !dbg !364
  %88 = icmp eq i8* null, %86, !dbg !364
  br i1 %88, label %if.then.i4.split.split, label %if.then.i4.split, !dbg !364

if.then.i4.split:                                 ; preds = %if.then.i4
  %89 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !364
  %90 = call i8* @_sym_build_not_equal(i8* %86, i8* %89), !dbg !364
  br label %if.then.i4.split.split, !dbg !364

if.then.i4.split.split:                           ; preds = %if.then.i4.split, %if.then.i4
  %91 = phi i8* [ null, %if.then.i4 ], [ %90, %if.then.i4.split ], !dbg !364
  %tobool1.i3 = icmp ne i32 %87, 0, !dbg !364
  %92 = icmp eq i8* null, %91, !dbg !365
  br i1 %92, label %if.then.i4.split.split.split.split, label %if.then.i4.split.split.split, !dbg !365

if.then.i4.split.split.split:                     ; preds = %if.then.i4.split.split
  call void @_sym_push_path_constraint_schedule(i8* %91, i1 %tobool1.i3, i64 115946288, i32 19, i32 1, i32 1080), !dbg !365
  br label %if.then.i4.split.split.split.split, !dbg !365

if.then.i4.split.split.split.split:               ; preds = %if.then.i4.split.split.split, %if.then.i4.split.split
  br i1 %tobool1.i3, label %if.end5.i10, label %if.then2.i7, !dbg !365

if.then2.i7:                                      ; preds = %if.then.i4.split.split.split.split
  call void @_sym_notify_basic_block(i64 115946368), !dbg !366
  %93 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @wdtpci_write_buf to i64), i64 1, i1 true), !dbg !366
  call void @__schedule__(i32 74, i32 1085, i32 1, i32 0, i8* @wdtpci_write_buf, i32 1), !dbg !366
  %94 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !366
  %95 = icmp eq i8* null, %93, !dbg !366
  br i1 %95, label %if.then2.i7.split.split, label %if.then2.i7.split, !dbg !366

if.then2.i7.split:                                ; preds = %if.then2.i7
  %96 = call i8* @_sym_build_sext(i8* %93, i8 24), !dbg !366
  br label %if.then2.i7.split.split, !dbg !366

if.then2.i7.split.split:                          ; preds = %if.then2.i7.split, %if.then2.i7
  %97 = phi i8* [ null, %if.then2.i7 ], [ %96, %if.then2.i7.split ], !dbg !366
  %conv.i5 = sext i8 %94 to i32, !dbg !366
  %98 = icmp eq i8* null, %97, !dbg !367
  br i1 %98, label %if.then2.i7.split.split.split.split, label %if.then2.i7.split.split.split, !dbg !367

if.then2.i7.split.split.split:                    ; preds = %if.then2.i7.split.split
  %99 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !367
  %100 = call i8* @_sym_build_not_equal(i8* %97, i8* %99), !dbg !367
  br label %if.then2.i7.split.split.split.split, !dbg !367

if.then2.i7.split.split.split.split:              ; preds = %if.then2.i7.split.split.split, %if.then2.i7.split.split
  %101 = phi i8* [ null, %if.then2.i7.split.split ], [ %100, %if.then2.i7.split.split.split ], !dbg !367
  %cmp.i6 = icmp ne i32 %conv.i5, 86, !dbg !367
  %102 = icmp eq i8* null, %101, !dbg !368
  br i1 %102, label %if.then2.i7.split.split.split.split.split.split, label %if.then2.i7.split.split.split.split.split, !dbg !368

if.then2.i7.split.split.split.split.split:        ; preds = %if.then2.i7.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %101, i1 %cmp.i6, i64 115947024, i32 20, i32 1, i32 1085), !dbg !368
  br label %if.then2.i7.split.split.split.split.split.split, !dbg !368

if.then2.i7.split.split.split.split.split.split:  ; preds = %if.then2.i7.split.split.split.split.split, %if.then2.i7.split.split.split.split
  br i1 %cmp.i6, label %if.then4.i8, label %if.end.i9, !dbg !368

if.then4.i8:                                      ; preds = %if.then2.i7.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115947616), !dbg !369
  call void @_sym_write_memory(i64 ptrtoint (i32* @expect_close to i64), i64 4, i8* null, i1 true), !dbg !369
  call void @__schedule__(i32 75, i32 1086, i32 1, i32 1, i8* bitcast (i32* @expect_close to i8*), i32 4), !dbg !369
  store i32 0, i32* @expect_close, align 4, !dbg !369
  br label %if.end.i9, !dbg !370

if.end.i9:                                        ; preds = %if.then4.i8, %if.then2.i7.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115947136), !dbg !371
  br label %if.end5.i10, !dbg !371

if.end5.i10:                                      ; preds = %if.end.i9, %if.then.i4.split.split.split.split
  call void @_sym_notify_basic_block(i64 115947376), !dbg !372
  br label %writer3_isr.exit, !dbg !372

writer3_isr.exit:                                 ; preds = %if.end5.i10, %closer2_isr.exit.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 115927440), !dbg !373
  %103 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt6 to i64), i64 4, i1 true), !dbg !373
  call void @__schedule__(i32 76, i32 1090, i32 1, i32 0, i8* bitcast (i32* @cnt6 to i8*), i32 4), !dbg !373
  %104 = load i32, i32* @cnt6, align 4, !dbg !373
  %105 = icmp eq i8* null, %103, !dbg !373
  br i1 %105, label %writer3_isr.exit.split.split, label %writer3_isr.exit.split, !dbg !373

writer3_isr.exit.split:                           ; preds = %writer3_isr.exit
  %106 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !373
  %107 = call i8* @_sym_build_add(i8* %103, i8* %106), !dbg !373
  br label %writer3_isr.exit.split.split, !dbg !373

writer3_isr.exit.split.split:                     ; preds = %writer3_isr.exit.split, %writer3_isr.exit
  %108 = phi i8* [ null, %writer3_isr.exit ], [ %107, %writer3_isr.exit.split ], !dbg !373
  %inc.i11 = add nsw i32 %104, 1, !dbg !373
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt6 to i64), i64 4, i8* %108, i1 true), !dbg !373
  call void @__schedule__(i32 77, i32 1090, i32 1, i32 1, i8* bitcast (i32* @cnt6 to i8*), i32 4), !dbg !373
  store i32 %inc.i11, i32* @cnt6, align 4, !dbg !373
  %109 = bitcast i32* %callId.addr.i1 to i8*, !dbg !374
  call void @__schedule__(i32 -1, i32 1130, i32 1, i32 3, i8* null, i32 -1), !dbg !375
  ret void, !dbg !375
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer2_isr(i32 %callId) #0 !dbg !327 {
entry:
  %callId.addr = alloca i32, align 4
  store i32 %callId, i32* %callId.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %callId.addr, metadata !376, metadata !DIExpression()), !dbg !377
  store i8 86, i8* @wdtpci_write_buf, align 1, !dbg !378
  store i32 42, i32* @expect_close, align 4, !dbg !379
  store i32 1, i32* @count, align 4, !dbg !380
  %0 = load i32, i32* @count, align 4, !dbg !381
  %tobool = icmp ne i32 %0, 0, !dbg !381
  br i1 %tobool, label %if.then, label %if.end6, !dbg !382

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @nowayout, align 4, !dbg !383
  %tobool1 = icmp ne i32 %1, 0, !dbg !383
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !384

if.then2:                                         ; preds = %if.then
  %2 = load i8, i8* @wdtpci_write_buf, align 1, !dbg !385
  %conv = sext i8 %2 to i32, !dbg !385
  %cmp = icmp ne i32 %conv, 86, !dbg !386
  br i1 %cmp, label %if.then4, label %if.end, !dbg !387

if.then4:                                         ; preds = %if.then2
  store i32 0, i32* @expect_close, align 4, !dbg !388
  br label %if.end, !dbg !389

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !390

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !391

if.end6:                                          ; preds = %if.end5, %entry
  %3 = load i32, i32* @expect_close, align 4, !dbg !392
  %cmp7 = icmp ne i32 %3, 42, !dbg !393
  br i1 %cmp7, label %if.then9, label %if.else, !dbg !394

if.then9:                                         ; preds = %if.end6
  call void @__assert_fail(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0), i8* getelementptr inbounds ([12 x i8], [12 x i8]* @.str.1, i64 0, i64 0), i32 1155, i8* getelementptr inbounds ([22 x i8], [22 x i8]* @__PRETTY_FUNCTION__.closer2_isr, i64 0, i64 0)) #5, !dbg !395
  unreachable, !dbg !395

if.else:                                          ; preds = %if.end6
  br label %if.end10

if.end10:                                         ; preds = %if.else
  store i32 0, i32* @expect_close, align 4, !dbg !396
  %4 = load i32, i32* @cnt2, align 4, !dbg !397
  %inc = add nsw i32 %4, 1, !dbg !397
  store i32 %inc, i32* @cnt2, align 4, !dbg !397
  ret void, !dbg !398
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer4(i8* %unused) #0 !dbg !399 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !402, metadata !DIExpression()), !dbg !403
  br label %while.cond, !dbg !404

while.cond:                                       ; preds = %while.body, %entry
  %0 = load i32, i32* @cnt5, align 4, !dbg !405
  %cmp = icmp slt i32 %0, 20, !dbg !406
  br i1 %cmp, label %while.body, label %while.end, !dbg !404

while.body:                                       ; preds = %while.cond
  call void @wdtpci_write(i32 0), !dbg !407
  %1 = load i32, i32* @cnt5, align 4, !dbg !409
  %inc = add nsw i32 %1, 1, !dbg !409
  store i32 %inc, i32* @cnt5, align 4, !dbg !409
  br label %while.cond, !dbg !404, !llvm.loop !410

while.end:                                        ; preds = %while.cond
  ret i8* null, !dbg !412
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer5(i8* %unused) #0 !dbg !413 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !414, metadata !DIExpression()), !dbg !415
  call void @wdtpci_write(i32 0), !dbg !416
  ret i8* null, !dbg !417
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer6(i8* %unused) #0 !dbg !418 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !419, metadata !DIExpression()), !dbg !420
  call void @wdtpci_write(i32 0), !dbg !421
  ret i8* null, !dbg !422
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer7(i8* %unused) #0 !dbg !423 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !424, metadata !DIExpression()), !dbg !425
  call void @wdtpci_write(i32 0), !dbg !426
  ret i8* null, !dbg !427
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer8(i8* %unused) #0 !dbg !428 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !429, metadata !DIExpression()), !dbg !430
  call void @wdtpci_write(i32 0), !dbg !431
  ret i8* null, !dbg !432
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer9(i8* %unused) #0 !dbg !433 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !434, metadata !DIExpression()), !dbg !435
  call void @wdtpci_write(i32 0), !dbg !436
  ret i8* null, !dbg !437
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer10(i8* %unused) #0 !dbg !438 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !439, metadata !DIExpression()), !dbg !440
  call void @wdtpci_write(i32 0), !dbg !441
  ret i8* null, !dbg !442
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer11(i8* %unused) #0 !dbg !443 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !444, metadata !DIExpression()), !dbg !445
  call void @wdtpci_write(i32 0), !dbg !446
  ret i8* null, !dbg !447
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer12(i8* %unused) #0 !dbg !448 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !449, metadata !DIExpression()), !dbg !450
  call void @wdtpci_write(i32 0), !dbg !451
  ret i8* null, !dbg !452
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer13(i8* %unused) #0 !dbg !453 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !454, metadata !DIExpression()), !dbg !455
  call void @wdtpci_write(i32 0), !dbg !456
  ret i8* null, !dbg !457
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer14(i8* %unused) #0 !dbg !458 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !459, metadata !DIExpression()), !dbg !460
  call void @wdtpci_write(i32 0), !dbg !461
  ret i8* null, !dbg !462
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer15(i8* %unused) #0 !dbg !463 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !464, metadata !DIExpression()), !dbg !465
  call void @wdtpci_write(i32 0), !dbg !466
  ret i8* null, !dbg !467
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer16(i8* %unused) #0 !dbg !468 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !469, metadata !DIExpression()), !dbg !470
  call void @wdtpci_write(i32 0), !dbg !471
  ret i8* null, !dbg !472
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer17(i8* %unused) #0 !dbg !473 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !474, metadata !DIExpression()), !dbg !475
  call void @wdtpci_write(i32 0), !dbg !476
  ret i8* null, !dbg !477
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer18(i8* %unused) #0 !dbg !478 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !479, metadata !DIExpression()), !dbg !480
  call void @wdtpci_write(i32 0), !dbg !481
  ret i8* null, !dbg !482
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer19(i8* %unused) #0 !dbg !483 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !484, metadata !DIExpression()), !dbg !485
  call void @wdtpci_write(i32 0), !dbg !486
  ret i8* null, !dbg !487
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer20(i8* %unused) #0 !dbg !488 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !489, metadata !DIExpression()), !dbg !490
  call void @wdtpci_write(i32 0), !dbg !491
  ret i8* null, !dbg !492
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer21(i8* %unused) #0 !dbg !493 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !494, metadata !DIExpression()), !dbg !495
  call void @wdtpci_write(i32 0), !dbg !496
  ret i8* null, !dbg !497
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer22(i8* %unused) #0 !dbg !498 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !499, metadata !DIExpression()), !dbg !500
  call void @wdtpci_write(i32 0), !dbg !501
  ret i8* null, !dbg !502
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer23(i8* %unused) #0 !dbg !503 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !504, metadata !DIExpression()), !dbg !505
  call void @wdtpci_write(i32 0), !dbg !506
  ret i8* null, !dbg !507
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer24(i8* %unused) #0 !dbg !508 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !509, metadata !DIExpression()), !dbg !510
  call void @wdtpci_write(i32 0), !dbg !511
  ret i8* null, !dbg !512
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer25(i8* %unused) #0 !dbg !513 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !514, metadata !DIExpression()), !dbg !515
  call void @wdtpci_write(i32 0), !dbg !516
  ret i8* null, !dbg !517
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer26(i8* %unused) #0 !dbg !518 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !519, metadata !DIExpression()), !dbg !520
  call void @wdtpci_write(i32 0), !dbg !521
  ret i8* null, !dbg !522
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer27(i8* %unused) #0 !dbg !523 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !524, metadata !DIExpression()), !dbg !525
  call void @wdtpci_write(i32 0), !dbg !526
  ret i8* null, !dbg !527
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer28(i8* %unused) #0 !dbg !528 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !529, metadata !DIExpression()), !dbg !530
  call void @wdtpci_write(i32 0), !dbg !531
  ret i8* null, !dbg !532
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer29(i8* %unused) #0 !dbg !533 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !534, metadata !DIExpression()), !dbg !535
  call void @wdtpci_write(i32 0), !dbg !536
  ret i8* null, !dbg !537
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !538 {
entry:
  call void @_sym_notify_basic_block(i64 115811088), !dbg !539
  ret void, !dbg !539
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !540 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  ret i32 0, !dbg !543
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
  store i32 0, i32* @cnt5, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @cnt6, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cnt2, align 4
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
!llvm.module.flags = !{!50, !51, !52}
!llvm.ident = !{!53}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "heartbeat", scope: !2, file: !3, line: 224, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "wdt_pci_2.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AS_NI/wdt_pci_2")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!8 = !{!0, !9, !12, !14, !16, !19, !21, !24, !26, !28, !30, !32, !34, !36, !38, !40, !42, !44, !46, !48}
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
!47 = distinct !DIGlobalVariable(name: "count", scope: !2, file: !3, line: 971, type: !11, isLocal: false, isDefinition: true)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(name: "buf", scope: !2, file: !3, line: 972, type: !11, isLocal: false, isDefinition: true)
!50 = !{i32 7, !"Dwarf Version", i32 4}
!51 = !{i32 2, !"Debug Info Version", i32 3}
!52 = !{i32 1, !"wchar_size", i32 4}
!53 = !{!"clang version 12.0.1"}
!54 = distinct !DISubprogram(name: "spin_lock", scope: !3, file: !3, line: 144, type: !55, scopeLine: 144, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!55 = !DISubroutineType(types: !56)
!56 = !{null, !11}
!57 = !DILocalVariable(name: "l", arg: 1, scope: !54, file: !3, line: 144, type: !11)
!58 = !DILocation(line: 144, column: 20, scope: !54)
!59 = !DILocation(line: 145, column: 3, scope: !54)
!60 = !DILocation(line: 146, column: 5, scope: !61)
!61 = distinct !DILexicalBlock(scope: !54, file: !3, line: 145, column: 6)
!62 = !DILocation(line: 146, column: 12, scope: !61)
!63 = distinct !{!63, !60, !64, !65}
!64 = !DILocation(line: 148, column: 5, scope: !61)
!65 = !{!"llvm.loop.mustprogress"}
!66 = !DILocation(line: 149, column: 3, scope: !61)
!67 = !DILocation(line: 150, column: 1, scope: !54)
!68 = distinct !DISubprogram(name: "spin_unlock", scope: !3, file: !3, line: 151, type: !55, scopeLine: 151, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!69 = !DILocalVariable(name: "l", arg: 1, scope: !68, file: !3, line: 151, type: !11)
!70 = !DILocation(line: 151, column: 22, scope: !68)
!71 = !DILocation(line: 152, column: 3, scope: !68)
!72 = !DILocation(line: 153, column: 7, scope: !73)
!73 = distinct !DILexicalBlock(scope: !68, file: !3, line: 152, column: 6)
!74 = !DILocation(line: 154, column: 3, scope: !73)
!75 = !DILocation(line: 155, column: 1, scope: !68)
!76 = distinct !DISubprogram(name: "outb", scope: !3, file: !3, line: 157, type: !77, scopeLine: 157, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!77 = !DISubroutineType(types: !78)
!78 = !{null, !11, !11}
!79 = !DILocalVariable(name: "v", arg: 1, scope: !76, file: !3, line: 157, type: !11)
!80 = !DILocation(line: 157, column: 15, scope: !76)
!81 = !DILocalVariable(name: "l", arg: 2, scope: !76, file: !3, line: 157, type: !11)
!82 = !DILocation(line: 157, column: 22, scope: !76)
!83 = !DILocation(line: 158, column: 3, scope: !76)
!84 = !DILocation(line: 159, column: 9, scope: !85)
!85 = distinct !DILexicalBlock(scope: !76, file: !3, line: 158, column: 6)
!86 = !DILocation(line: 159, column: 7, scope: !85)
!87 = !DILocation(line: 160, column: 3, scope: !85)
!88 = !DILocation(line: 161, column: 1, scope: !76)
!89 = distinct !DISubprogram(name: "udelay", scope: !3, file: !3, line: 167, type: !55, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!90 = !DILocalVariable(name: "t", arg: 1, scope: !89, file: !3, line: 167, type: !11)
!91 = !DILocation(line: 167, column: 17, scope: !89)
!92 = !DILocation(line: 168, column: 2, scope: !89)
!93 = !DILocation(line: 170, column: 3, scope: !94)
!94 = distinct !DILexicalBlock(scope: !89, file: !3, line: 168, column: 5)
!95 = !DILocation(line: 171, column: 1, scope: !89)
!96 = distinct !DISubprogram(name: "clear_bit", scope: !3, file: !3, line: 175, type: !77, scopeLine: 175, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!97 = !DILocalVariable(name: "unused", arg: 1, scope: !96, file: !3, line: 175, type: !11)
!98 = !DILocation(line: 175, column: 20, scope: !96)
!99 = !DILocalVariable(name: "v", arg: 2, scope: !96, file: !3, line: 175, type: !11)
!100 = !DILocation(line: 175, column: 32, scope: !96)
!101 = !DILocation(line: 176, column: 3, scope: !96)
!102 = !DILocation(line: 177, column: 7, scope: !103)
!103 = distinct !DILexicalBlock(scope: !96, file: !3, line: 176, column: 6)
!104 = !DILocation(line: 178, column: 3, scope: !103)
!105 = !DILocation(line: 179, column: 1, scope: !96)
!106 = distinct !DISubprogram(name: "up", scope: !3, file: !3, line: 183, type: !55, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!107 = !DILocalVariable(name: "a", arg: 1, scope: !106, file: !3, line: 183, type: !11)
!108 = !DILocation(line: 183, column: 13, scope: !106)
!109 = !DILocation(line: 184, column: 3, scope: !106)
!110 = !DILocation(line: 184, column: 10, scope: !111)
!111 = distinct !DILexicalBlock(scope: !106, file: !3, line: 184, column: 6)
!112 = !DILocation(line: 185, column: 4, scope: !111)
!113 = !DILocation(line: 186, column: 1, scope: !106)
!114 = distinct !DISubprogram(name: "wdt_ctr_load", scope: !3, file: !3, line: 268, type: !77, scopeLine: 268, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!115 = !DILocalVariable(name: "ctr", arg: 1, scope: !114, file: !3, line: 268, type: !11)
!116 = !DILocation(line: 268, column: 23, scope: !114)
!117 = !DILocalVariable(name: "val", arg: 2, scope: !114, file: !3, line: 268, type: !11)
!118 = !DILocation(line: 268, column: 32, scope: !114)
!119 = !DILocation(line: 269, column: 3, scope: !114)
!120 = !DILocation(line: 271, column: 3, scope: !121)
!121 = distinct !DILexicalBlock(scope: !114, file: !3, line: 269, column: 6)
!122 = !DILocation(line: 272, column: 1, scope: !114)
!123 = distinct !DISubprogram(name: "wdtpci_stop", scope: !3, file: !3, line: 330, type: !124, scopeLine: 330, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!124 = !DISubroutineType(types: !125)
!125 = !{null}
!126 = !DILocation(line: 331, column: 3, scope: !123)
!127 = !DILocation(line: 332, column: 14, scope: !128)
!128 = distinct !DILexicalBlock(scope: !123, file: !3, line: 331, column: 6)
!129 = !DILocation(line: 332, column: 4, scope: !128)
!130 = !DILocation(line: 334, column: 11, scope: !128)
!131 = !DILocation(line: 335, column: 5, scope: !128)
!132 = !DILocation(line: 336, column: 16, scope: !128)
!133 = !DILocation(line: 336, column: 4, scope: !128)
!134 = !DILocation(line: 337, column: 3, scope: !128)
!135 = !DILocation(line: 338, column: 1, scope: !123)
!136 = distinct !DISubprogram(name: "wdtpci_write", scope: !3, file: !3, line: 528, type: !55, scopeLine: 528, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!137 = !DILocalVariable(name: "count", arg: 1, scope: !136, file: !3, line: 528, type: !11)
!138 = !DILocation(line: 528, column: 23, scope: !136)
!139 = !DILocation(line: 529, column: 3, scope: !136)
!140 = !DILocation(line: 530, column: 9, scope: !141)
!141 = distinct !DILexicalBlock(scope: !142, file: !3, line: 530, column: 9)
!142 = distinct !DILexicalBlock(scope: !136, file: !3, line: 529, column: 6)
!143 = !DILocation(line: 530, column: 9, scope: !142)
!144 = !DILocation(line: 531, column: 12, scope: !145)
!145 = distinct !DILexicalBlock(scope: !146, file: !3, line: 531, column: 11)
!146 = distinct !DILexicalBlock(scope: !141, file: !3, line: 530, column: 16)
!147 = !DILocation(line: 531, column: 11, scope: !146)
!148 = !DILocation(line: 534, column: 22, scope: !149)
!149 = distinct !DILexicalBlock(scope: !145, file: !3, line: 531, column: 22)
!150 = !DILocation(line: 536, column: 13, scope: !151)
!151 = distinct !DILexicalBlock(scope: !149, file: !3, line: 536, column: 13)
!152 = !DILocation(line: 536, column: 30, scope: !151)
!153 = !DILocation(line: 536, column: 13, scope: !149)
!154 = !DILocation(line: 537, column: 24, scope: !155)
!155 = distinct !DILexicalBlock(scope: !151, file: !3, line: 536, column: 38)
!156 = !DILocation(line: 538, column: 9, scope: !155)
!157 = !DILocation(line: 539, column: 7, scope: !149)
!158 = !DILocation(line: 540, column: 5, scope: !146)
!159 = !DILocation(line: 541, column: 3, scope: !142)
!160 = !DILocation(line: 542, column: 1, scope: !136)
!161 = distinct !DISubprogram(name: "wdtpci_release", scope: !3, file: !3, line: 663, type: !124, scopeLine: 663, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!162 = !DILocation(line: 664, column: 3, scope: !161)
!163 = !DILocation(line: 665, column: 9, scope: !164)
!164 = distinct !DILexicalBlock(scope: !165, file: !3, line: 665, column: 9)
!165 = distinct !DILexicalBlock(scope: !161, file: !3, line: 664, column: 6)
!166 = !DILocation(line: 665, column: 22, scope: !164)
!167 = !DILocation(line: 665, column: 9, scope: !165)
!168 = !DILocation(line: 667, column: 5, scope: !169)
!169 = distinct !DILexicalBlock(scope: !164, file: !3, line: 665, column: 29)
!170 = !DILocation(line: 669, column: 7, scope: !171)
!171 = distinct !DILexicalBlock(scope: !164, file: !3, line: 667, column: 12)
!172 = !DILocation(line: 671, column: 18, scope: !165)
!173 = !DILocation(line: 672, column: 8, scope: !165)
!174 = !DILocation(line: 672, column: 5, scope: !165)
!175 = !DILocation(line: 673, column: 3, scope: !165)
!176 = !DILocation(line: 674, column: 1, scope: !161)
!177 = distinct !DISubprogram(name: "task_main", scope: !3, file: !3, line: 987, type: !124, scopeLine: 988, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!178 = !DILocation(line: 993, column: 26, scope: !177)
!179 = !DILocation(line: 994, column: 22, scope: !177)
!180 = !DILocation(line: 995, column: 15, scope: !177)
!181 = !DILocation(line: 997, column: 13, scope: !182)
!182 = distinct !DILexicalBlock(scope: !177, file: !3, line: 997, column: 13)
!183 = !DILocation(line: 997, column: 13, scope: !177)
!184 = !DILocation(line: 998, column: 18, scope: !185)
!185 = distinct !DILexicalBlock(scope: !186, file: !3, line: 998, column: 17)
!186 = distinct !DILexicalBlock(scope: !182, file: !3, line: 997, column: 20)
!187 = !DILocation(line: 998, column: 17, scope: !186)
!188 = !DILocation(line: 1003, column: 21, scope: !189)
!189 = distinct !DILexicalBlock(scope: !190, file: !3, line: 1003, column: 21)
!190 = distinct !DILexicalBlock(scope: !185, file: !3, line: 998, column: 28)
!191 = !DILocation(line: 1003, column: 38, scope: !189)
!192 = !DILocation(line: 1003, column: 21, scope: !190)
!193 = !DILocation(line: 1004, column: 34, scope: !194)
!194 = distinct !DILexicalBlock(scope: !189, file: !3, line: 1003, column: 46)
!195 = !DILocation(line: 1005, column: 17, scope: !194)
!196 = !DILocation(line: 1006, column: 13, scope: !190)
!197 = !DILocation(line: 1007, column: 9, scope: !186)
!198 = !DILocation(line: 1010, column: 13, scope: !199)
!199 = distinct !DILexicalBlock(scope: !177, file: !3, line: 1010, column: 13)
!200 = !DILocation(line: 1010, column: 26, scope: !199)
!201 = !DILocation(line: 1010, column: 13, scope: !177)
!202 = !DILocation(line: 1011, column: 13, scope: !203)
!203 = distinct !DILexicalBlock(scope: !204, file: !3, line: 1011, column: 13)
!204 = distinct !DILexicalBlock(scope: !205, file: !3, line: 1011, column: 13)
!205 = distinct !DILexicalBlock(scope: !199, file: !3, line: 1010, column: 33)
!206 = !DILocation(line: 1015, column: 22, scope: !177)
!207 = !DILocation(line: 1017, column: 13, scope: !177)
!208 = !DILocation(line: 1020, column: 1, scope: !177)
!209 = distinct !DISubprogram(name: "isr1", scope: !3, file: !3, line: 1024, type: !124, scopeLine: 1025, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!210 = !DILocation(line: 1027, column: 15, scope: !209)
!211 = !DILocation(line: 1028, column: 22, scope: !209)
!212 = !DILocation(line: 1030, column: 13, scope: !213)
!213 = distinct !DILexicalBlock(scope: !209, file: !3, line: 1030, column: 13)
!214 = !DILocation(line: 1030, column: 13, scope: !209)
!215 = !DILocation(line: 1031, column: 18, scope: !216)
!216 = distinct !DILexicalBlock(scope: !217, file: !3, line: 1031, column: 17)
!217 = distinct !DILexicalBlock(scope: !213, file: !3, line: 1030, column: 20)
!218 = !DILocation(line: 1031, column: 17, scope: !217)
!219 = !DILocation(line: 1036, column: 21, scope: !220)
!220 = distinct !DILexicalBlock(scope: !221, file: !3, line: 1036, column: 21)
!221 = distinct !DILexicalBlock(scope: !216, file: !3, line: 1031, column: 28)
!222 = !DILocation(line: 1036, column: 38, scope: !220)
!223 = !DILocation(line: 1036, column: 21, scope: !221)
!224 = !DILocation(line: 1037, column: 34, scope: !225)
!225 = distinct !DILexicalBlock(scope: !220, file: !3, line: 1036, column: 46)
!226 = !DILocation(line: 1038, column: 17, scope: !225)
!227 = !DILocation(line: 1039, column: 13, scope: !221)
!228 = !DILocation(line: 1040, column: 9, scope: !217)
!229 = !DILocation(line: 1041, column: 13, scope: !209)
!230 = !DILocation(line: 1051, column: 15, scope: !231, inlinedAt: !232)
!231 = distinct !DISubprogram(name: "writer2_isr", scope: !3, file: !3, line: 1048, type: !55, scopeLine: 1049, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!232 = distinct !DILocation(line: 1044, column: 2, scope: !209)
!233 = !DILocation(line: 1052, column: 22, scope: !231, inlinedAt: !232)
!234 = !DILocation(line: 1054, column: 13, scope: !235, inlinedAt: !232)
!235 = distinct !DILexicalBlock(scope: !231, file: !3, line: 1054, column: 13)
!236 = !DILocation(line: 1054, column: 13, scope: !231, inlinedAt: !232)
!237 = !DILocation(line: 1055, column: 18, scope: !238, inlinedAt: !232)
!238 = distinct !DILexicalBlock(scope: !239, file: !3, line: 1055, column: 17)
!239 = distinct !DILexicalBlock(scope: !235, file: !3, line: 1054, column: 20)
!240 = !DILocation(line: 1055, column: 17, scope: !239, inlinedAt: !232)
!241 = !DILocation(line: 1060, column: 21, scope: !242, inlinedAt: !232)
!242 = distinct !DILexicalBlock(scope: !243, file: !3, line: 1060, column: 21)
!243 = distinct !DILexicalBlock(scope: !238, file: !3, line: 1055, column: 28)
!244 = !DILocation(line: 1060, column: 38, scope: !242, inlinedAt: !232)
!245 = !DILocation(line: 1060, column: 21, scope: !243, inlinedAt: !232)
!246 = !DILocation(line: 1061, column: 34, scope: !247, inlinedAt: !232)
!247 = distinct !DILexicalBlock(scope: !242, file: !3, line: 1060, column: 46)
!248 = !DILocation(line: 1062, column: 17, scope: !247, inlinedAt: !232)
!249 = !DILocation(line: 1063, column: 13, scope: !243, inlinedAt: !232)
!250 = !DILocation(line: 1064, column: 9, scope: !239, inlinedAt: !232)
!251 = !DILocation(line: 1065, column: 13, scope: !231, inlinedAt: !232)
!252 = !DILocation(line: 1068, column: 1, scope: !231, inlinedAt: !232)
!253 = !DILocation(line: 1045, column: 1, scope: !209)
!254 = !DILocalVariable(name: "callId", arg: 1, scope: !231, file: !3, line: 1048, type: !11)
!255 = !DILocation(line: 1048, column: 22, scope: !231)
!256 = !DILocation(line: 1051, column: 15, scope: !231)
!257 = !DILocation(line: 1052, column: 22, scope: !231)
!258 = !DILocation(line: 1054, column: 13, scope: !235)
!259 = !DILocation(line: 1054, column: 13, scope: !231)
!260 = !DILocation(line: 1055, column: 18, scope: !238)
!261 = !DILocation(line: 1055, column: 17, scope: !239)
!262 = !DILocation(line: 1060, column: 21, scope: !242)
!263 = !DILocation(line: 1060, column: 38, scope: !242)
!264 = !DILocation(line: 1060, column: 21, scope: !243)
!265 = !DILocation(line: 1061, column: 34, scope: !247)
!266 = !DILocation(line: 1062, column: 17, scope: !247)
!267 = !DILocation(line: 1063, column: 13, scope: !243)
!268 = !DILocation(line: 1064, column: 9, scope: !239)
!269 = !DILocation(line: 1065, column: 13, scope: !231)
!270 = !DILocation(line: 1068, column: 1, scope: !231)
!271 = distinct !DISubprogram(name: "writer3_isr", scope: !3, file: !3, line: 1071, type: !55, scopeLine: 1072, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!272 = !DILocalVariable(name: "callId", arg: 1, scope: !271, file: !3, line: 1071, type: !11)
!273 = !DILocation(line: 1071, column: 22, scope: !271)
!274 = !DILocation(line: 1076, column: 15, scope: !271)
!275 = !DILocation(line: 1077, column: 22, scope: !271)
!276 = !DILocation(line: 1079, column: 13, scope: !277)
!277 = distinct !DILexicalBlock(scope: !271, file: !3, line: 1079, column: 13)
!278 = !DILocation(line: 1079, column: 13, scope: !271)
!279 = !DILocation(line: 1080, column: 18, scope: !280)
!280 = distinct !DILexicalBlock(scope: !281, file: !3, line: 1080, column: 17)
!281 = distinct !DILexicalBlock(scope: !277, file: !3, line: 1079, column: 20)
!282 = !DILocation(line: 1080, column: 17, scope: !281)
!283 = !DILocation(line: 1085, column: 21, scope: !284)
!284 = distinct !DILexicalBlock(scope: !285, file: !3, line: 1085, column: 21)
!285 = distinct !DILexicalBlock(scope: !280, file: !3, line: 1080, column: 28)
!286 = !DILocation(line: 1085, column: 38, scope: !284)
!287 = !DILocation(line: 1085, column: 21, scope: !285)
!288 = !DILocation(line: 1086, column: 34, scope: !289)
!289 = distinct !DILexicalBlock(scope: !284, file: !3, line: 1085, column: 46)
!290 = !DILocation(line: 1087, column: 17, scope: !289)
!291 = !DILocation(line: 1088, column: 13, scope: !285)
!292 = !DILocation(line: 1089, column: 9, scope: !281)
!293 = !DILocation(line: 1090, column: 13, scope: !271)
!294 = !DILocation(line: 1093, column: 1, scope: !271)
!295 = distinct !DISubprogram(name: "isr2", scope: !3, file: !3, line: 1097, type: !124, scopeLine: 1098, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!296 = !DILocation(line: 1101, column: 26, scope: !295)
!297 = !DILocation(line: 1102, column: 22, scope: !295)
!298 = !DILocation(line: 1103, column: 15, scope: !295)
!299 = !DILocation(line: 1105, column: 13, scope: !300)
!300 = distinct !DILexicalBlock(scope: !295, file: !3, line: 1105, column: 13)
!301 = !DILocation(line: 1105, column: 13, scope: !295)
!302 = !DILocation(line: 1106, column: 18, scope: !303)
!303 = distinct !DILexicalBlock(scope: !304, file: !3, line: 1106, column: 17)
!304 = distinct !DILexicalBlock(scope: !300, file: !3, line: 1105, column: 20)
!305 = !DILocation(line: 1106, column: 17, scope: !304)
!306 = !DILocation(line: 1111, column: 21, scope: !307)
!307 = distinct !DILexicalBlock(scope: !308, file: !3, line: 1111, column: 21)
!308 = distinct !DILexicalBlock(scope: !303, file: !3, line: 1106, column: 28)
!309 = !DILocation(line: 1111, column: 38, scope: !307)
!310 = !DILocation(line: 1111, column: 21, scope: !308)
!311 = !DILocation(line: 1112, column: 34, scope: !312)
!312 = distinct !DILexicalBlock(scope: !307, file: !3, line: 1111, column: 46)
!313 = !DILocation(line: 1113, column: 17, scope: !312)
!314 = !DILocation(line: 1114, column: 13, scope: !308)
!315 = !DILocation(line: 1115, column: 9, scope: !304)
!316 = !DILocation(line: 1118, column: 13, scope: !317)
!317 = distinct !DILexicalBlock(scope: !295, file: !3, line: 1118, column: 13)
!318 = !DILocation(line: 1118, column: 26, scope: !317)
!319 = !DILocation(line: 1118, column: 13, scope: !295)
!320 = !DILocation(line: 1119, column: 13, scope: !321)
!321 = distinct !DILexicalBlock(scope: !322, file: !3, line: 1119, column: 13)
!322 = distinct !DILexicalBlock(scope: !323, file: !3, line: 1119, column: 13)
!323 = distinct !DILexicalBlock(scope: !317, file: !3, line: 1118, column: 33)
!324 = !DILocation(line: 1123, column: 22, scope: !295)
!325 = !DILocation(line: 1125, column: 13, scope: !295)
!326 = !DILocation(line: 1137, column: 26, scope: !327, inlinedAt: !328)
!327 = distinct !DISubprogram(name: "closer2_isr", scope: !3, file: !3, line: 1133, type: !55, scopeLine: 1134, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!328 = distinct !DILocation(line: 1128, column: 2, scope: !295)
!329 = !DILocation(line: 1138, column: 22, scope: !327, inlinedAt: !328)
!330 = !DILocation(line: 1139, column: 15, scope: !327, inlinedAt: !328)
!331 = !DILocation(line: 1141, column: 13, scope: !332, inlinedAt: !328)
!332 = distinct !DILexicalBlock(scope: !327, file: !3, line: 1141, column: 13)
!333 = !DILocation(line: 1141, column: 13, scope: !327, inlinedAt: !328)
!334 = !DILocation(line: 1142, column: 18, scope: !335, inlinedAt: !328)
!335 = distinct !DILexicalBlock(scope: !336, file: !3, line: 1142, column: 17)
!336 = distinct !DILexicalBlock(scope: !332, file: !3, line: 1141, column: 20)
!337 = !DILocation(line: 1142, column: 17, scope: !336, inlinedAt: !328)
!338 = !DILocation(line: 1147, column: 21, scope: !339, inlinedAt: !328)
!339 = distinct !DILexicalBlock(scope: !340, file: !3, line: 1147, column: 21)
!340 = distinct !DILexicalBlock(scope: !335, file: !3, line: 1142, column: 28)
!341 = !DILocation(line: 1147, column: 38, scope: !339, inlinedAt: !328)
!342 = !DILocation(line: 1147, column: 21, scope: !340, inlinedAt: !328)
!343 = !DILocation(line: 1148, column: 34, scope: !344, inlinedAt: !328)
!344 = distinct !DILexicalBlock(scope: !339, file: !3, line: 1147, column: 46)
!345 = !DILocation(line: 1149, column: 17, scope: !344, inlinedAt: !328)
!346 = !DILocation(line: 1150, column: 13, scope: !340, inlinedAt: !328)
!347 = !DILocation(line: 1151, column: 9, scope: !336, inlinedAt: !328)
!348 = !DILocation(line: 1154, column: 13, scope: !349, inlinedAt: !328)
!349 = distinct !DILexicalBlock(scope: !327, file: !3, line: 1154, column: 13)
!350 = !DILocation(line: 1154, column: 26, scope: !349, inlinedAt: !328)
!351 = !DILocation(line: 1154, column: 13, scope: !327, inlinedAt: !328)
!352 = !DILocation(line: 1155, column: 13, scope: !353, inlinedAt: !328)
!353 = distinct !DILexicalBlock(scope: !354, file: !3, line: 1155, column: 13)
!354 = distinct !DILexicalBlock(scope: !355, file: !3, line: 1155, column: 13)
!355 = distinct !DILexicalBlock(scope: !349, file: !3, line: 1154, column: 33)
!356 = !DILocation(line: 1159, column: 22, scope: !327, inlinedAt: !328)
!357 = !DILocation(line: 1161, column: 13, scope: !327, inlinedAt: !328)
!358 = !DILocation(line: 1164, column: 1, scope: !327, inlinedAt: !328)
!359 = !DILocation(line: 1076, column: 15, scope: !271, inlinedAt: !360)
!360 = distinct !DILocation(line: 1129, column: 2, scope: !295)
!361 = !DILocation(line: 1077, column: 22, scope: !271, inlinedAt: !360)
!362 = !DILocation(line: 1079, column: 13, scope: !277, inlinedAt: !360)
!363 = !DILocation(line: 1079, column: 13, scope: !271, inlinedAt: !360)
!364 = !DILocation(line: 1080, column: 18, scope: !280, inlinedAt: !360)
!365 = !DILocation(line: 1080, column: 17, scope: !281, inlinedAt: !360)
!366 = !DILocation(line: 1085, column: 21, scope: !284, inlinedAt: !360)
!367 = !DILocation(line: 1085, column: 38, scope: !284, inlinedAt: !360)
!368 = !DILocation(line: 1085, column: 21, scope: !285, inlinedAt: !360)
!369 = !DILocation(line: 1086, column: 34, scope: !289, inlinedAt: !360)
!370 = !DILocation(line: 1087, column: 17, scope: !289, inlinedAt: !360)
!371 = !DILocation(line: 1088, column: 13, scope: !285, inlinedAt: !360)
!372 = !DILocation(line: 1089, column: 9, scope: !281, inlinedAt: !360)
!373 = !DILocation(line: 1090, column: 13, scope: !271, inlinedAt: !360)
!374 = !DILocation(line: 1093, column: 1, scope: !271, inlinedAt: !360)
!375 = !DILocation(line: 1130, column: 1, scope: !295)
!376 = !DILocalVariable(name: "callId", arg: 1, scope: !327, file: !3, line: 1133, type: !11)
!377 = !DILocation(line: 1133, column: 22, scope: !327)
!378 = !DILocation(line: 1137, column: 26, scope: !327)
!379 = !DILocation(line: 1138, column: 22, scope: !327)
!380 = !DILocation(line: 1139, column: 15, scope: !327)
!381 = !DILocation(line: 1141, column: 13, scope: !332)
!382 = !DILocation(line: 1141, column: 13, scope: !327)
!383 = !DILocation(line: 1142, column: 18, scope: !335)
!384 = !DILocation(line: 1142, column: 17, scope: !336)
!385 = !DILocation(line: 1147, column: 21, scope: !339)
!386 = !DILocation(line: 1147, column: 38, scope: !339)
!387 = !DILocation(line: 1147, column: 21, scope: !340)
!388 = !DILocation(line: 1148, column: 34, scope: !344)
!389 = !DILocation(line: 1149, column: 17, scope: !344)
!390 = !DILocation(line: 1150, column: 13, scope: !340)
!391 = !DILocation(line: 1151, column: 9, scope: !336)
!392 = !DILocation(line: 1154, column: 13, scope: !349)
!393 = !DILocation(line: 1154, column: 26, scope: !349)
!394 = !DILocation(line: 1154, column: 13, scope: !327)
!395 = !DILocation(line: 1155, column: 13, scope: !353)
!396 = !DILocation(line: 1159, column: 22, scope: !327)
!397 = !DILocation(line: 1161, column: 13, scope: !327)
!398 = !DILocation(line: 1164, column: 1, scope: !327)
!399 = distinct !DISubprogram(name: "writer4", scope: !3, file: !3, line: 1167, type: !400, scopeLine: 1167, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!400 = !DISubroutineType(types: !401)
!401 = !{!7, !7}
!402 = !DILocalVariable(name: "unused", arg: 1, scope: !399, file: !3, line: 1167, type: !7)
!403 = !DILocation(line: 1167, column: 21, scope: !399)
!404 = !DILocation(line: 1168, column: 5, scope: !399)
!405 = !DILocation(line: 1168, column: 12, scope: !399)
!406 = !DILocation(line: 1168, column: 17, scope: !399)
!407 = !DILocation(line: 1169, column: 9, scope: !408)
!408 = distinct !DILexicalBlock(scope: !399, file: !3, line: 1168, column: 26)
!409 = !DILocation(line: 1170, column: 13, scope: !408)
!410 = distinct !{!410, !404, !411, !65}
!411 = !DILocation(line: 1171, column: 5, scope: !399)
!412 = !DILocation(line: 1172, column: 5, scope: !399)
!413 = distinct !DISubprogram(name: "writer5", scope: !3, file: !3, line: 1175, type: !400, scopeLine: 1175, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!414 = !DILocalVariable(name: "unused", arg: 1, scope: !413, file: !3, line: 1175, type: !7)
!415 = !DILocation(line: 1175, column: 21, scope: !413)
!416 = !DILocation(line: 1176, column: 3, scope: !413)
!417 = !DILocation(line: 1177, column: 3, scope: !413)
!418 = distinct !DISubprogram(name: "writer6", scope: !3, file: !3, line: 1180, type: !400, scopeLine: 1180, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!419 = !DILocalVariable(name: "unused", arg: 1, scope: !418, file: !3, line: 1180, type: !7)
!420 = !DILocation(line: 1180, column: 21, scope: !418)
!421 = !DILocation(line: 1181, column: 3, scope: !418)
!422 = !DILocation(line: 1182, column: 3, scope: !418)
!423 = distinct !DISubprogram(name: "writer7", scope: !3, file: !3, line: 1185, type: !400, scopeLine: 1185, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!424 = !DILocalVariable(name: "unused", arg: 1, scope: !423, file: !3, line: 1185, type: !7)
!425 = !DILocation(line: 1185, column: 21, scope: !423)
!426 = !DILocation(line: 1186, column: 3, scope: !423)
!427 = !DILocation(line: 1187, column: 3, scope: !423)
!428 = distinct !DISubprogram(name: "writer8", scope: !3, file: !3, line: 1190, type: !400, scopeLine: 1190, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!429 = !DILocalVariable(name: "unused", arg: 1, scope: !428, file: !3, line: 1190, type: !7)
!430 = !DILocation(line: 1190, column: 21, scope: !428)
!431 = !DILocation(line: 1191, column: 3, scope: !428)
!432 = !DILocation(line: 1192, column: 3, scope: !428)
!433 = distinct !DISubprogram(name: "writer9", scope: !3, file: !3, line: 1195, type: !400, scopeLine: 1195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!434 = !DILocalVariable(name: "unused", arg: 1, scope: !433, file: !3, line: 1195, type: !7)
!435 = !DILocation(line: 1195, column: 21, scope: !433)
!436 = !DILocation(line: 1196, column: 3, scope: !433)
!437 = !DILocation(line: 1197, column: 3, scope: !433)
!438 = distinct !DISubprogram(name: "writer10", scope: !3, file: !3, line: 1200, type: !400, scopeLine: 1200, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!439 = !DILocalVariable(name: "unused", arg: 1, scope: !438, file: !3, line: 1200, type: !7)
!440 = !DILocation(line: 1200, column: 22, scope: !438)
!441 = !DILocation(line: 1201, column: 3, scope: !438)
!442 = !DILocation(line: 1202, column: 3, scope: !438)
!443 = distinct !DISubprogram(name: "writer11", scope: !3, file: !3, line: 1205, type: !400, scopeLine: 1205, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!444 = !DILocalVariable(name: "unused", arg: 1, scope: !443, file: !3, line: 1205, type: !7)
!445 = !DILocation(line: 1205, column: 22, scope: !443)
!446 = !DILocation(line: 1206, column: 3, scope: !443)
!447 = !DILocation(line: 1207, column: 3, scope: !443)
!448 = distinct !DISubprogram(name: "writer12", scope: !3, file: !3, line: 1210, type: !400, scopeLine: 1210, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!449 = !DILocalVariable(name: "unused", arg: 1, scope: !448, file: !3, line: 1210, type: !7)
!450 = !DILocation(line: 1210, column: 22, scope: !448)
!451 = !DILocation(line: 1211, column: 3, scope: !448)
!452 = !DILocation(line: 1212, column: 3, scope: !448)
!453 = distinct !DISubprogram(name: "writer13", scope: !3, file: !3, line: 1215, type: !400, scopeLine: 1215, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!454 = !DILocalVariable(name: "unused", arg: 1, scope: !453, file: !3, line: 1215, type: !7)
!455 = !DILocation(line: 1215, column: 22, scope: !453)
!456 = !DILocation(line: 1216, column: 3, scope: !453)
!457 = !DILocation(line: 1217, column: 3, scope: !453)
!458 = distinct !DISubprogram(name: "writer14", scope: !3, file: !3, line: 1220, type: !400, scopeLine: 1220, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!459 = !DILocalVariable(name: "unused", arg: 1, scope: !458, file: !3, line: 1220, type: !7)
!460 = !DILocation(line: 1220, column: 22, scope: !458)
!461 = !DILocation(line: 1221, column: 3, scope: !458)
!462 = !DILocation(line: 1222, column: 3, scope: !458)
!463 = distinct !DISubprogram(name: "writer15", scope: !3, file: !3, line: 1225, type: !400, scopeLine: 1225, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!464 = !DILocalVariable(name: "unused", arg: 1, scope: !463, file: !3, line: 1225, type: !7)
!465 = !DILocation(line: 1225, column: 22, scope: !463)
!466 = !DILocation(line: 1226, column: 3, scope: !463)
!467 = !DILocation(line: 1227, column: 3, scope: !463)
!468 = distinct !DISubprogram(name: "writer16", scope: !3, file: !3, line: 1230, type: !400, scopeLine: 1230, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!469 = !DILocalVariable(name: "unused", arg: 1, scope: !468, file: !3, line: 1230, type: !7)
!470 = !DILocation(line: 1230, column: 22, scope: !468)
!471 = !DILocation(line: 1231, column: 3, scope: !468)
!472 = !DILocation(line: 1232, column: 3, scope: !468)
!473 = distinct !DISubprogram(name: "writer17", scope: !3, file: !3, line: 1235, type: !400, scopeLine: 1235, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!474 = !DILocalVariable(name: "unused", arg: 1, scope: !473, file: !3, line: 1235, type: !7)
!475 = !DILocation(line: 1235, column: 22, scope: !473)
!476 = !DILocation(line: 1236, column: 3, scope: !473)
!477 = !DILocation(line: 1237, column: 3, scope: !473)
!478 = distinct !DISubprogram(name: "writer18", scope: !3, file: !3, line: 1240, type: !400, scopeLine: 1240, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!479 = !DILocalVariable(name: "unused", arg: 1, scope: !478, file: !3, line: 1240, type: !7)
!480 = !DILocation(line: 1240, column: 22, scope: !478)
!481 = !DILocation(line: 1241, column: 3, scope: !478)
!482 = !DILocation(line: 1242, column: 3, scope: !478)
!483 = distinct !DISubprogram(name: "writer19", scope: !3, file: !3, line: 1245, type: !400, scopeLine: 1245, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!484 = !DILocalVariable(name: "unused", arg: 1, scope: !483, file: !3, line: 1245, type: !7)
!485 = !DILocation(line: 1245, column: 22, scope: !483)
!486 = !DILocation(line: 1246, column: 3, scope: !483)
!487 = !DILocation(line: 1247, column: 3, scope: !483)
!488 = distinct !DISubprogram(name: "writer20", scope: !3, file: !3, line: 1250, type: !400, scopeLine: 1250, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!489 = !DILocalVariable(name: "unused", arg: 1, scope: !488, file: !3, line: 1250, type: !7)
!490 = !DILocation(line: 1250, column: 22, scope: !488)
!491 = !DILocation(line: 1251, column: 3, scope: !488)
!492 = !DILocation(line: 1252, column: 3, scope: !488)
!493 = distinct !DISubprogram(name: "writer21", scope: !3, file: !3, line: 1255, type: !400, scopeLine: 1255, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!494 = !DILocalVariable(name: "unused", arg: 1, scope: !493, file: !3, line: 1255, type: !7)
!495 = !DILocation(line: 1255, column: 22, scope: !493)
!496 = !DILocation(line: 1256, column: 3, scope: !493)
!497 = !DILocation(line: 1257, column: 3, scope: !493)
!498 = distinct !DISubprogram(name: "writer22", scope: !3, file: !3, line: 1260, type: !400, scopeLine: 1260, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!499 = !DILocalVariable(name: "unused", arg: 1, scope: !498, file: !3, line: 1260, type: !7)
!500 = !DILocation(line: 1260, column: 22, scope: !498)
!501 = !DILocation(line: 1261, column: 3, scope: !498)
!502 = !DILocation(line: 1262, column: 3, scope: !498)
!503 = distinct !DISubprogram(name: "writer23", scope: !3, file: !3, line: 1265, type: !400, scopeLine: 1265, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!504 = !DILocalVariable(name: "unused", arg: 1, scope: !503, file: !3, line: 1265, type: !7)
!505 = !DILocation(line: 1265, column: 22, scope: !503)
!506 = !DILocation(line: 1266, column: 3, scope: !503)
!507 = !DILocation(line: 1267, column: 3, scope: !503)
!508 = distinct !DISubprogram(name: "writer24", scope: !3, file: !3, line: 1270, type: !400, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!509 = !DILocalVariable(name: "unused", arg: 1, scope: !508, file: !3, line: 1270, type: !7)
!510 = !DILocation(line: 1270, column: 22, scope: !508)
!511 = !DILocation(line: 1271, column: 3, scope: !508)
!512 = !DILocation(line: 1272, column: 3, scope: !508)
!513 = distinct !DISubprogram(name: "writer25", scope: !3, file: !3, line: 1275, type: !400, scopeLine: 1275, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!514 = !DILocalVariable(name: "unused", arg: 1, scope: !513, file: !3, line: 1275, type: !7)
!515 = !DILocation(line: 1275, column: 22, scope: !513)
!516 = !DILocation(line: 1276, column: 3, scope: !513)
!517 = !DILocation(line: 1277, column: 3, scope: !513)
!518 = distinct !DISubprogram(name: "writer26", scope: !3, file: !3, line: 1280, type: !400, scopeLine: 1280, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!519 = !DILocalVariable(name: "unused", arg: 1, scope: !518, file: !3, line: 1280, type: !7)
!520 = !DILocation(line: 1280, column: 22, scope: !518)
!521 = !DILocation(line: 1281, column: 3, scope: !518)
!522 = !DILocation(line: 1282, column: 3, scope: !518)
!523 = distinct !DISubprogram(name: "writer27", scope: !3, file: !3, line: 1285, type: !400, scopeLine: 1285, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!524 = !DILocalVariable(name: "unused", arg: 1, scope: !523, file: !3, line: 1285, type: !7)
!525 = !DILocation(line: 1285, column: 22, scope: !523)
!526 = !DILocation(line: 1286, column: 3, scope: !523)
!527 = !DILocation(line: 1287, column: 3, scope: !523)
!528 = distinct !DISubprogram(name: "writer28", scope: !3, file: !3, line: 1290, type: !400, scopeLine: 1290, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!529 = !DILocalVariable(name: "unused", arg: 1, scope: !528, file: !3, line: 1290, type: !7)
!530 = !DILocation(line: 1290, column: 22, scope: !528)
!531 = !DILocation(line: 1291, column: 3, scope: !528)
!532 = !DILocation(line: 1292, column: 3, scope: !528)
!533 = distinct !DISubprogram(name: "writer29", scope: !3, file: !3, line: 1295, type: !400, scopeLine: 1295, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!534 = !DILocalVariable(name: "unused", arg: 1, scope: !533, file: !3, line: 1295, type: !7)
!535 = !DILocation(line: 1295, column: 22, scope: !533)
!536 = !DILocation(line: 1296, column: 3, scope: !533)
!537 = !DILocation(line: 1297, column: 3, scope: !533)
!538 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 1300, type: !124, scopeLine: 1300, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!539 = !DILocation(line: 1302, column: 1, scope: !538)
!540 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 1304, type: !541, scopeLine: 1304, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!541 = !DISubroutineType(types: !542)
!542 = !{!11}
!543 = !DILocation(line: 1352, column: 3, scope: !540)
