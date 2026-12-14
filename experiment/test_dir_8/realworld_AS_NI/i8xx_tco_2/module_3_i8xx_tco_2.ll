; ModuleID = 'module_2_i8xx_tco_2.ll'
source_filename = "i8xx_tco_2.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@heartbeat = dso_local global i32 30, align 4, !dbg !0
@nowayout = dso_local global i32 0, align 4, !dbg !8
@tco1_rld = dso_local global i8 0, align 1, !dbg !24
@tco_lock = dso_local global i32 0, align 4, !dbg !14
@tco_expect_close = dso_local global i8 0, align 1, !dbg !19
@.str = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.1 = private unnamed_addr constant [13 x i8] c"i8xx_tco_2.c\00", align 1
@__PRETTY_FUNCTION__.i8xx_tco_release = private unnamed_addr constant [24 x i8] c"void i8xx_tco_release()\00", align 1
@timer_alive = dso_local global i64 0, align 8, !dbg !16
@tco_write_buf = dso_local global i8 0, align 1, !dbg !22
@cnt1 = dso_local global i32 0, align 4, !dbg !42
@__PRETTY_FUNCTION__.isr1 = private unnamed_addr constant [12 x i8] c"void isr1()\00", align 1
@cnt2 = dso_local global i32 0, align 4, !dbg !44
@cnt3 = dso_local global i32 0, align 4, !dbg !46
@cnt4 = dso_local global i32 0, align 4, !dbg !48
@ACPIBASE = dso_local global i32 0, align 4, !dbg !11
@tco1_cnt_b0 = dso_local global i32 0, align 4, !dbg !26
@tco1_cnt_b1 = dso_local global i32 0, align 4, !dbg !28
@tco1_cnt_b2 = dso_local global i32 0, align 4, !dbg !30
@tco1_cnt_b3 = dso_local global i32 0, align 4, !dbg !32
@tco1_cnt_b4 = dso_local global i32 0, align 4, !dbg !34
@tco1_cnt_b5 = dso_local global i32 0, align 4, !dbg !36
@tco1_cnt_b6 = dso_local global i32 0, align 4, !dbg !38
@tco1_cnt_b7 = dso_local global i32 0, align 4, !dbg !40
@cnt5 = dso_local global i32 0, align 4, !dbg !50
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [3 x void ()*] [void ()* @isr1, void ()* @isr2, void ()* @task_main]
@__thread_functions__ = constant void ()** getelementptr inbounds ([3 x void ()*], [3 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 3
@__thread_priorities_internal_array = private constant [3 x i32] [i32 1, i32 2, i32 0]
@__thread_priorities__ = constant i32* getelementptr inbounds ([3 x i32], [3 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_lock(i32 %l) #0 !dbg !56 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !59, metadata !DIExpression()), !dbg !60
  br label %do.body, !dbg !61

do.body:                                          ; preds = %entry
  br label %while.cond, !dbg !62

while.cond:                                       ; preds = %while.body, %do.body
  %0 = load i32, i32* %l.addr, align 4, !dbg !64
  %tobool = icmp ne i32 %0, 0, !dbg !62
  br i1 %tobool, label %while.body, label %while.end, !dbg !62

while.body:                                       ; preds = %while.cond
  br label %while.cond, !dbg !62, !llvm.loop !65

while.end:                                        ; preds = %while.cond
  br label %do.end, !dbg !68

do.end:                                           ; preds = %while.end
  ret void, !dbg !69
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_unlock(i32 %l) #0 !dbg !70 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !71, metadata !DIExpression()), !dbg !72
  br label %do.body, !dbg !73

do.body:                                          ; preds = %entry
  store i32 0, i32* %l.addr, align 4, !dbg !74
  br label %do.end, !dbg !76

do.end:                                           ; preds = %do.body
  ret void, !dbg !77
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @outb(i32 %v, i32 %l) #0 !dbg !78 {
entry:
  %v.addr = alloca i32, align 4
  %l.addr = alloca i32, align 4
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !81, metadata !DIExpression()), !dbg !82
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !83, metadata !DIExpression()), !dbg !84
  br label %do.body, !dbg !85

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %v.addr, align 4, !dbg !86
  store i32 %0, i32* %l.addr, align 4, !dbg !88
  br label %do.end, !dbg !89

do.end:                                           ; preds = %do.body
  ret void, !dbg !90
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @clear_bit(i32 %unused, i32 %v) #0 !dbg !91 {
entry:
  %unused.addr = alloca i32, align 4
  %v.addr = alloca i32, align 4
  store i32 %unused, i32* %unused.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %unused.addr, metadata !92, metadata !DIExpression()), !dbg !93
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !94, metadata !DIExpression()), !dbg !95
  br label %do.body, !dbg !96

do.body:                                          ; preds = %entry
  store i32 0, i32* %v.addr, align 4, !dbg !97
  br label %do.end, !dbg !99

do.end:                                           ; preds = %do.body
  ret void, !dbg !100
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local zeroext i8 @seconds_to_ticks(i32 %seconds) #0 !dbg !101 {
entry:
  %seconds.addr = alloca i32, align 4
  store i32 %seconds, i32* %seconds.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %seconds.addr, metadata !105, metadata !DIExpression()), !dbg !106
  %0 = load i32, i32* %seconds.addr, align 4, !dbg !107
  %mul = mul nsw i32 %0, 10, !dbg !108
  %div = sdiv i32 %mul, 6, !dbg !109
  %conv = trunc i32 %div to i8, !dbg !110
  ret i8 %conv, !dbg !111
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @tco_timer_keepalive() #0 !dbg !112 {
entry:
  br label %do.body, !dbg !115

do.body:                                          ; preds = %entry
  %0 = load i8, i8* @tco1_rld, align 1, !dbg !116
  %conv = sext i8 %0 to i32, !dbg !116
  call void @outb(i32 1, i32 %conv), !dbg !118
  br label %do.end, !dbg !119

do.end:                                           ; preds = %do.body
  ret void, !dbg !120
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @tco_timer_set_heartbeat(i32 %t) #0 !dbg !121 {
entry:
  %retval = alloca i32, align 4
  %t.addr = alloca i32, align 4
  %val = alloca i8, align 1
  %tmrval = alloca i8, align 1
  store i32 %t, i32* %t.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %t.addr, metadata !124, metadata !DIExpression()), !dbg !125
  call void @llvm.dbg.declare(metadata i8* %val, metadata !126, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.declare(metadata i8* %tmrval, metadata !128, metadata !DIExpression()), !dbg !129
  %0 = load i32, i32* %t.addr, align 4, !dbg !130
  %call = call zeroext i8 @seconds_to_ticks(i32 %0), !dbg !131
  store i8 %call, i8* %tmrval, align 1, !dbg !132
  %1 = load i8, i8* %tmrval, align 1, !dbg !133
  %conv = zext i8 %1 to i32, !dbg !133
  %cmp = icmp sgt i32 %conv, 63, !dbg !135
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !136

lor.lhs.false:                                    ; preds = %entry
  %2 = load i8, i8* %tmrval, align 1, !dbg !137
  %conv2 = zext i8 %2 to i32, !dbg !137
  %cmp3 = icmp slt i32 %conv2, 4, !dbg !138
  br i1 %cmp3, label %if.then, label %if.end, !dbg !139

if.then:                                          ; preds = %lor.lhs.false, %entry
  store i32 -22, i32* %retval, align 4, !dbg !140
  br label %return, !dbg !140

if.end:                                           ; preds = %lor.lhs.false
  %3 = load i32, i32* @tco_lock, align 4, !dbg !141
  call void @spin_lock(i32 %3), !dbg !142
  store i8 0, i8* %val, align 1, !dbg !143
  %4 = load i8, i8* %val, align 1, !dbg !144
  %conv5 = zext i8 %4 to i32, !dbg !144
  %and = and i32 %conv5, 192, !dbg !144
  %conv6 = trunc i32 %and to i8, !dbg !144
  store i8 %conv6, i8* %val, align 1, !dbg !144
  %5 = load i8, i8* %tmrval, align 1, !dbg !145
  %conv7 = zext i8 %5 to i32, !dbg !145
  %6 = load i8, i8* %val, align 1, !dbg !146
  %conv8 = zext i8 %6 to i32, !dbg !146
  %or = or i32 %conv8, %conv7, !dbg !146
  %conv9 = trunc i32 %or to i8, !dbg !146
  store i8 %conv9, i8* %val, align 1, !dbg !146
  store i8 0, i8* %val, align 1, !dbg !147
  %7 = load i32, i32* @tco_lock, align 4, !dbg !148
  call void @spin_unlock(i32 %7), !dbg !149
  %8 = load i8, i8* %val, align 1, !dbg !150
  %conv10 = zext i8 %8 to i32, !dbg !150
  %and11 = and i32 %conv10, 63, !dbg !152
  %9 = load i8, i8* %tmrval, align 1, !dbg !153
  %conv12 = zext i8 %9 to i32, !dbg !153
  %cmp13 = icmp ne i32 %and11, %conv12, !dbg !154
  br i1 %cmp13, label %if.then15, label %if.end16, !dbg !155

if.then15:                                        ; preds = %if.end
  store i32 -22, i32* %retval, align 4, !dbg !156
  br label %return, !dbg !156

if.end16:                                         ; preds = %if.end
  %10 = load i32, i32* %t.addr, align 4, !dbg !157
  store i32 %10, i32* @heartbeat, align 4, !dbg !158
  store i32 0, i32* %retval, align 4, !dbg !159
  br label %return, !dbg !159

return:                                           ; preds = %if.end16, %if.then15, %if.then
  %11 = load i32, i32* %retval, align 4, !dbg !160
  ret i32 %11, !dbg !160
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @i8xx_tco_release() #0 !dbg !161 {
entry:
  br label %do.body, !dbg !162

do.body:                                          ; preds = %entry
  %0 = load i8, i8* @tco_expect_close, align 1, !dbg !163
  %conv = sext i8 %0 to i32, !dbg !163
  %cmp = icmp eq i32 %conv, 42, !dbg !166
  br i1 %cmp, label %if.then, label %if.else, !dbg !167

if.then:                                          ; preds = %do.body
  br label %if.end, !dbg !168

if.else:                                          ; preds = %do.body
  call void @__assert_fail(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0), i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.1, i64 0, i64 0), i32 375, i8* getelementptr inbounds ([24 x i8], [24 x i8]* @__PRETTY_FUNCTION__.i8xx_tco_release, i64 0, i64 0)) #5, !dbg !170
  unreachable, !dbg !170

if.end:                                           ; preds = %if.then
  %1 = load i64, i64* @timer_alive, align 8, !dbg !174
  %conv2 = trunc i64 %1 to i32, !dbg !174
  call void @clear_bit(i32 0, i32 %conv2), !dbg !175
  store i8 0, i8* @tco_expect_close, align 1, !dbg !176
  br label %do.end, !dbg !177

do.end:                                           ; preds = %if.end
  ret void, !dbg !178
}

; Function Attrs: noreturn nounwind
declare dso_local void @__assert_fail(i8*, i8*, i32, i8*) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @i8xx_tco_write(i32 %len) #0 !dbg !179 {
entry:
  %len.addr = alloca i32, align 4
  store i32 %len, i32* %len.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %len.addr, metadata !180, metadata !DIExpression()), !dbg !181
  br label %do.body, !dbg !182

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %len.addr, align 4, !dbg !183
  %tobool = icmp ne i32 %0, 0, !dbg !183
  br i1 %tobool, label %if.then, label %if.end6, !dbg !186

if.then:                                          ; preds = %do.body
  %1 = load i32, i32* @nowayout, align 4, !dbg !187
  %tobool1 = icmp ne i32 %1, 0, !dbg !187
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !190

if.then2:                                         ; preds = %if.then
  store i8 0, i8* @tco_expect_close, align 1, !dbg !191
  %2 = load i8, i8* @tco_write_buf, align 1, !dbg !193
  %conv = sext i8 %2 to i32, !dbg !193
  %cmp = icmp eq i32 %conv, 86, !dbg !195
  br i1 %cmp, label %if.then4, label %if.end, !dbg !196

if.then4:                                         ; preds = %if.then2
  store i8 42, i8* @tco_expect_close, align 1, !dbg !197
  br label %if.end, !dbg !199

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !200

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !201

if.end6:                                          ; preds = %if.end5, %do.body
  call void @tco_timer_keepalive(), !dbg !202
  br label %do.end, !dbg !203

do.end:                                           ; preds = %if.end6
  ret void, !dbg !204
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_main() #0 !dbg !205 {
entry:
  call void @_sym_notify_basic_block(i64 107223120)
  %v.addr.i = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i8* null, i1 true), !dbg !206
  call void @__schedule__(i32 13, i32 750, i32 2, i32 1, i8* @tco_write_buf, i32 1), !dbg !206
  store i8 86, i8* @tco_write_buf, align 1, !dbg !206
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 1, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !207
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !207
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !207
  call void @__schedule__(i32 14, i32 423, i32 2, i32 0, i8* %4, i32 4), !dbg !207
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !207
  %6 = icmp eq i8* null, %3, !dbg !207
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !207

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !207
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !207
  br label %entry.split.split, !dbg !207

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !207
  %tobool.i = icmp ne i32 %5, 0, !dbg !207
  %10 = icmp eq i8* null, %9, !dbg !209
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !209

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 107446656, i32 0, i32 2, i32 423), !dbg !209
  br label %entry.split.split.split.split, !dbg !209

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !209

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 107447056), !dbg !210
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !210
  call void @__schedule__(i32 15, i32 424, i32 2, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !210
  %12 = load i32, i32* @nowayout, align 4, !dbg !210
  %13 = icmp eq i8* null, %11, !dbg !210
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !210

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !210
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !210
  br label %if.then.i.split.split, !dbg !210

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !210
  %tobool1.i = icmp ne i32 %12, 0, !dbg !210
  %17 = icmp eq i8* null, %16, !dbg !211
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !211

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 107447584, i32 1, i32 2, i32 424), !dbg !211
  br label %if.then.i.split.split.split.split, !dbg !211

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !211

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 107447664), !dbg !212
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !212
  call void @__schedule__(i32 16, i32 427, i32 2, i32 1, i8* @tco_expect_close, i32 1), !dbg !212
  store i8 0, i8* @tco_expect_close, align 1, !dbg !212
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !213
  call void @__schedule__(i32 17, i32 429, i32 2, i32 0, i8* @tco_write_buf, i32 1), !dbg !213
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !213
  %20 = icmp eq i8* null, %18, !dbg !213
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !213

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !213
  br label %if.then2.i.split.split, !dbg !213

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !213
  %conv.i = sext i8 %19 to i32, !dbg !213
  %23 = icmp eq i8* null, %22, !dbg !214
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !214

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !214
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !214
  br label %if.then2.i.split.split.split.split, !dbg !214

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !214
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !214
  %27 = icmp eq i8* null, %26, !dbg !215
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !215

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 107448432, i32 2, i32 2, i32 429), !dbg !215
  br label %if.then2.i.split.split.split.split.split.split, !dbg !215

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !215

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107449024), !dbg !216
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !216
  call void @__schedule__(i32 18, i32 430, i32 2, i32 1, i8* @tco_expect_close, i32 1), !dbg !216
  store i8 42, i8* @tco_expect_close, align 1, !dbg !216
  br label %if.end.i, !dbg !217

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107448544), !dbg !218
  br label %if.end5.i, !dbg !218

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 107448784), !dbg !219
  br label %i8xx_tco_write.exit, !dbg !219

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 107402832), !dbg !220
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !220
  call void @__schedule__(i32 19, i32 276, i32 2, i32 0, i8* @tco1_rld, i32 1), !dbg !220
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !220
  %30 = icmp eq i8* null, %28, !dbg !220
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !220

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !220
  br label %i8xx_tco_write.exit.split.split, !dbg !220

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !220
  %conv.i1 = sext i8 %29 to i32, !dbg !220
  %33 = bitcast i32* %v.addr.i to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i1, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i to i64, !dbg !222
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !222
  %39 = bitcast i32* %v.addr.i to i8*, !dbg !222
  call void @__schedule__(i32 20, i32 152, i32 2, i32 0, i8* %39, i32 4), !dbg !222
  %40 = load i32, i32* %v.addr.i, align 4, !dbg !222
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !224
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !224
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !224
  call void @__schedule__(i32 21, i32 152, i32 2, i32 1, i8* %42, i32 4), !dbg !224
  store i32 %40, i32* %l.addr.i, align 4, !dbg !224
  %43 = bitcast i32* %v.addr.i to i8*, !dbg !225
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !225
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !226
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !227
  call void @__schedule__(i32 22, i32 752, i32 2, i32 1, i8* @tco_expect_close, i32 1), !dbg !227
  store i8 42, i8* @tco_expect_close, align 1, !dbg !227
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !228
  call void @__schedule__(i32 23, i32 754, i32 2, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !228
  %47 = load i32, i32* @cnt1, align 4, !dbg !228
  %48 = icmp eq i8* null, %46, !dbg !228
  br i1 %48, label %i8xx_tco_write.exit.split.split.split.split, label %i8xx_tco_write.exit.split.split.split, !dbg !228

i8xx_tco_write.exit.split.split.split:            ; preds = %i8xx_tco_write.exit.split.split
  %49 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !228
  %50 = call i8* @_sym_build_add(i8* %46, i8* %49), !dbg !228
  br label %i8xx_tco_write.exit.split.split.split.split, !dbg !228

i8xx_tco_write.exit.split.split.split.split:      ; preds = %i8xx_tco_write.exit.split.split.split, %i8xx_tco_write.exit.split.split
  %51 = phi i8* [ null, %i8xx_tco_write.exit.split.split ], [ %50, %i8xx_tco_write.exit.split.split.split ], !dbg !228
  %inc = add nsw i32 %47, 1, !dbg !228
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %51, i1 true), !dbg !228
  call void @__schedule__(i32 24, i32 754, i32 2, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !228
  store i32 %inc, i32* @cnt1, align 4, !dbg !228
  call void @__schedule__(i32 -1, i32 757, i32 2, i32 3, i8* null, i32 -1), !dbg !229
  ret void, !dbg !229
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr1() #0 !dbg !230 {
entry:
  call void @_sym_notify_basic_block(i64 107235120)
  %v.addr.i15 = alloca i32, align 4
  %l.addr.i16 = alloca i32, align 4
  %v.addr.i13 = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %len.addr.i2 = alloca i32, align 4
  %callId.addr.i = alloca i32, align 4
  %unused.addr.i = alloca i32, align 4
  %v.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i8* null, i1 true), !dbg !231
  call void @__schedule__(i32 25, i32 763, i32 0, i32 1, i8* @tco_write_buf, i32 1), !dbg !231
  store i8 86, i8* @tco_write_buf, align 1, !dbg !231
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 1, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !232
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !232
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !232
  call void @__schedule__(i32 26, i32 423, i32 0, i32 0, i8* %4, i32 4), !dbg !232
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !232
  %6 = icmp eq i8* null, %3, !dbg !232
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !232

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !232
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !232
  br label %entry.split.split, !dbg !232

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !232
  %tobool.i = icmp ne i32 %5, 0, !dbg !232
  %10 = icmp eq i8* null, %9, !dbg !234
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !234

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 107403040, i32 3, i32 0, i32 423), !dbg !234
  br label %entry.split.split.split.split, !dbg !234

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !234

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 107413184), !dbg !235
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !235
  call void @__schedule__(i32 27, i32 424, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !235
  %12 = load i32, i32* @nowayout, align 4, !dbg !235
  %13 = icmp eq i8* null, %11, !dbg !235
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !235

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !235
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !235
  br label %if.then.i.split.split, !dbg !235

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !235
  %tobool1.i = icmp ne i32 %12, 0, !dbg !235
  %17 = icmp eq i8* null, %16, !dbg !236
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !236

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 107413760, i32 4, i32 0, i32 424), !dbg !236
  br label %if.then.i.split.split.split.split, !dbg !236

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !236

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 107413520), !dbg !237
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !237
  call void @__schedule__(i32 28, i32 427, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !237
  store i8 0, i8* @tco_expect_close, align 1, !dbg !237
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !238
  call void @__schedule__(i32 29, i32 429, i32 0, i32 0, i8* @tco_write_buf, i32 1), !dbg !238
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !238
  %20 = icmp eq i8* null, %18, !dbg !238
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !238

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !238
  br label %if.then2.i.split.split, !dbg !238

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !238
  %conv.i = sext i8 %19 to i32, !dbg !238
  %23 = icmp eq i8* null, %22, !dbg !239
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !239

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !239
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !239
  br label %if.then2.i.split.split.split.split, !dbg !239

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !239
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !239
  %27 = icmp eq i8* null, %26, !dbg !240
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !240

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 107416896, i32 5, i32 0, i32 429), !dbg !240
  br label %if.then2.i.split.split.split.split.split.split, !dbg !240

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !240

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107417456), !dbg !241
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !241
  call void @__schedule__(i32 30, i32 430, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !241
  store i8 42, i8* @tco_expect_close, align 1, !dbg !241
  br label %if.end.i, !dbg !242

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107416976), !dbg !243
  br label %if.end5.i, !dbg !243

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 107417216), !dbg !244
  br label %i8xx_tco_write.exit, !dbg !244

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 107402752), !dbg !245
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !245
  call void @__schedule__(i32 31, i32 276, i32 0, i32 0, i8* @tco1_rld, i32 1), !dbg !245
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !245
  %30 = icmp eq i8* null, %28, !dbg !245
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !245

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !245
  br label %i8xx_tco_write.exit.split.split, !dbg !245

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !245
  %conv.i1 = sext i8 %29 to i32, !dbg !245
  %33 = bitcast i32* %v.addr.i13 to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i13 to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i13, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i1, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i13 to i64, !dbg !247
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !247
  %39 = bitcast i32* %v.addr.i13 to i8*, !dbg !247
  call void @__schedule__(i32 32, i32 152, i32 0, i32 0, i8* %39, i32 4), !dbg !247
  %40 = load i32, i32* %v.addr.i13, align 4, !dbg !247
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !249
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !249
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !249
  call void @__schedule__(i32 33, i32 152, i32 0, i32 1, i8* %42, i32 4), !dbg !249
  store i32 %40, i32* %l.addr.i, align 4, !dbg !249
  %43 = bitcast i32* %v.addr.i13 to i8*, !dbg !250
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !250
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !251
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !252
  call void @__schedule__(i32 34, i32 765, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !252
  store i8 42, i8* @tco_expect_close, align 1, !dbg !252
  br label %do.body, !dbg !253

do.body:                                          ; preds = %i8xx_tco_write.exit.split.split
  call void @_sym_notify_basic_block(i64 107235568), !dbg !254
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i1 true), !dbg !254
  call void @__schedule__(i32 35, i32 771, i32 0, i32 0, i8* @tco_expect_close, i32 1), !dbg !254
  %47 = load i8, i8* @tco_expect_close, align 1, !dbg !254
  %48 = icmp eq i8* null, %46, !dbg !254
  br i1 %48, label %do.body.split.split, label %do.body.split, !dbg !254

do.body.split:                                    ; preds = %do.body
  %49 = call i8* @_sym_build_sext(i8* %46, i8 24), !dbg !254
  br label %do.body.split.split, !dbg !254

do.body.split.split:                              ; preds = %do.body.split, %do.body
  %50 = phi i8* [ null, %do.body ], [ %49, %do.body.split ], !dbg !254
  %conv = sext i8 %47 to i32, !dbg !254
  %51 = icmp eq i8* null, %50, !dbg !257
  br i1 %51, label %do.body.split.split.split.split, label %do.body.split.split.split, !dbg !257

do.body.split.split.split:                        ; preds = %do.body.split.split
  %52 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !257
  %53 = call i8* @_sym_build_equal(i8* %50, i8* %52), !dbg !257
  br label %do.body.split.split.split.split, !dbg !257

do.body.split.split.split.split:                  ; preds = %do.body.split.split.split, %do.body.split.split
  %54 = phi i8* [ null, %do.body.split.split ], [ %53, %do.body.split.split.split ], !dbg !257
  %cmp = icmp eq i32 %conv, 42, !dbg !257
  %55 = icmp eq i8* null, %54, !dbg !258
  br i1 %55, label %do.body.split.split.split.split.split.split, label %do.body.split.split.split.split.split, !dbg !258

do.body.split.split.split.split.split:            ; preds = %do.body.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %54, i1 %cmp, i64 107238016, i32 6, i32 0, i32 771), !dbg !258
  br label %do.body.split.split.split.split.split.split, !dbg !258

do.body.split.split.split.split.split.split:      ; preds = %do.body.split.split.split.split.split, %do.body.split.split.split.split
  br i1 %cmp, label %if.then, label %if.else, !dbg !258

if.then:                                          ; preds = %do.body.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107235648), !dbg !259
  br label %if.end, !dbg !259

if.else:                                          ; preds = %do.body.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107235728), !dbg !261
  call void @_sym_notify_call(i64 107238464), !dbg !261
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !261
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !261
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !261
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !261
  call void @__dd4av_assert_fail__(i32 776, i32 0), !dbg !261
  call void @_sym_notify_ret(i64 107238464), !dbg !261
  unreachable, !dbg !261

if.end:                                           ; preds = %if.then
  call void @_sym_notify_basic_block(i64 107235808), !dbg !265
  %56 = call i8* @_sym_read_memory(i64 ptrtoint (i64* @timer_alive to i64), i64 8, i1 true), !dbg !265
  call void @__schedule__(i32 36, i32 779, i32 0, i32 0, i8* bitcast (i64* @timer_alive to i8*), i32 8), !dbg !265
  %57 = load i64, i64* @timer_alive, align 8, !dbg !265
  %58 = icmp eq i8* null, %56, !dbg !265
  br i1 %58, label %if.end.split.split, label %if.end.split, !dbg !265

if.end.split:                                     ; preds = %if.end
  %59 = call i8* @_sym_build_trunc(i8* %56, i8 32), !dbg !265
  br label %if.end.split.split, !dbg !265

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %60 = phi i8* [ null, %if.end ], [ %59, %if.end.split ], !dbg !265
  %conv2 = trunc i64 %57 to i32, !dbg !265
  %61 = bitcast i32* %unused.addr.i to i8*
  %62 = bitcast i32* %v.addr.i to i8*
  %63 = ptrtoint i32* %unused.addr.i to i64
  call void @_sym_write_memory(i64 %63, i64 4, i8* null, i1 true)
  store i32 0, i32* %unused.addr.i, align 4
  %64 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %64, i64 4, i8* %60, i1 true)
  store i32 %conv2, i32* %v.addr.i, align 4
  %65 = ptrtoint i32* %v.addr.i to i64, !dbg !266
  call void @_sym_write_memory(i64 %65, i64 4, i8* null, i1 true), !dbg !266
  %66 = bitcast i32* %v.addr.i to i8*, !dbg !266
  call void @__schedule__(i32 37, i32 162, i32 0, i32 1, i8* %66, i32 4), !dbg !266
  store i32 0, i32* %v.addr.i, align 4, !dbg !266
  %67 = bitcast i32* %unused.addr.i to i8*, !dbg !268
  %68 = bitcast i32* %v.addr.i to i8*, !dbg !268
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !269
  call void @__schedule__(i32 38, i32 780, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !269
  store i8 0, i8* @tco_expect_close, align 1, !dbg !269
  br label %do.end, !dbg !270

do.end:                                           ; preds = %if.end.split.split
  call void @_sym_notify_basic_block(i64 107235888), !dbg !271
  %69 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !271
  call void @__schedule__(i32 39, i32 782, i32 0, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !271
  %70 = load i32, i32* @cnt2, align 4, !dbg !271
  %71 = icmp eq i8* null, %69, !dbg !271
  br i1 %71, label %do.end.split.split, label %do.end.split, !dbg !271

do.end.split:                                     ; preds = %do.end
  %72 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !271
  %73 = call i8* @_sym_build_add(i8* %69, i8* %72), !dbg !271
  br label %do.end.split.split, !dbg !271

do.end.split.split:                               ; preds = %do.end.split, %do.end
  %74 = phi i8* [ null, %do.end ], [ %73, %do.end.split ], !dbg !271
  %inc = add nsw i32 %70, 1, !dbg !271
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %74, i1 true), !dbg !271
  call void @__schedule__(i32 40, i32 782, i32 0, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !271
  store i32 %inc, i32* @cnt2, align 4, !dbg !271
  %75 = bitcast i32* %callId.addr.i to i8*
  %76 = ptrtoint i32* %callId.addr.i to i64
  call void @_sym_write_memory(i64 %76, i64 4, i8* null, i1 true)
  store i32 1, i32* %callId.addr.i, align 4
  %77 = bitcast i32* %len.addr.i2 to i8*
  %78 = ptrtoint i32* %len.addr.i2 to i64
  call void @_sym_write_memory(i64 %78, i64 4, i8* null, i1 true)
  store i32 0, i32* %len.addr.i2, align 4
  %79 = ptrtoint i32* %len.addr.i2 to i64, !dbg !272
  %80 = call i8* @_sym_read_memory(i64 %79, i64 4, i1 true), !dbg !272
  %81 = bitcast i32* %len.addr.i2 to i8*, !dbg !272
  call void @__schedule__(i32 41, i32 423, i32 0, i32 0, i8* %81, i32 4), !dbg !272
  %82 = load i32, i32* %len.addr.i2, align 4, !dbg !272
  %83 = icmp eq i8* null, %80, !dbg !272
  br i1 %83, label %do.end.split.split.split.split, label %do.end.split.split.split, !dbg !272

do.end.split.split.split:                         ; preds = %do.end.split.split
  %84 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !272
  %85 = call i8* @_sym_build_not_equal(i8* %80, i8* %84), !dbg !272
  br label %do.end.split.split.split.split, !dbg !272

do.end.split.split.split.split:                   ; preds = %do.end.split.split.split, %do.end.split.split
  %86 = phi i8* [ null, %do.end.split.split ], [ %85, %do.end.split.split.split ], !dbg !272
  %tobool.i3 = icmp ne i32 %82, 0, !dbg !272
  %87 = icmp eq i8* null, %86, !dbg !276
  br i1 %87, label %do.end.split.split.split.split.split.split, label %do.end.split.split.split.split.split, !dbg !276

do.end.split.split.split.split.split:             ; preds = %do.end.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %86, i1 %tobool.i3, i64 107438096, i32 7, i32 0, i32 423), !dbg !276
  br label %do.end.split.split.split.split.split.split, !dbg !276

do.end.split.split.split.split.split.split:       ; preds = %do.end.split.split.split.split.split, %do.end.split.split.split.split
  br i1 %tobool.i3, label %if.then.i5, label %i8xx_tco_write.exit12, !dbg !276

if.then.i5:                                       ; preds = %do.end.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107438576), !dbg !277
  %88 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !277
  call void @__schedule__(i32 42, i32 424, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !277
  %89 = load i32, i32* @nowayout, align 4, !dbg !277
  %90 = icmp eq i8* null, %88, !dbg !277
  br i1 %90, label %if.then.i5.split.split, label %if.then.i5.split, !dbg !277

if.then.i5.split:                                 ; preds = %if.then.i5
  %91 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !277
  %92 = call i8* @_sym_build_not_equal(i8* %88, i8* %91), !dbg !277
  br label %if.then.i5.split.split, !dbg !277

if.then.i5.split.split:                           ; preds = %if.then.i5.split, %if.then.i5
  %93 = phi i8* [ null, %if.then.i5 ], [ %92, %if.then.i5.split ], !dbg !277
  %tobool1.i4 = icmp ne i32 %89, 0, !dbg !277
  %94 = icmp eq i8* null, %93, !dbg !278
  br i1 %94, label %if.then.i5.split.split.split.split, label %if.then.i5.split.split.split, !dbg !278

if.then.i5.split.split.split:                     ; preds = %if.then.i5.split.split
  call void @_sym_push_path_constraint_schedule(i8* %93, i1 %tobool1.i4, i64 107439104, i32 8, i32 0, i32 424), !dbg !278
  br label %if.then.i5.split.split.split.split, !dbg !278

if.then.i5.split.split.split.split:               ; preds = %if.then.i5.split.split.split, %if.then.i5.split.split
  br i1 %tobool1.i4, label %if.end5.i11, label %if.then2.i8, !dbg !278

if.then2.i8:                                      ; preds = %if.then.i5.split.split.split.split
  call void @_sym_notify_basic_block(i64 107439184), !dbg !279
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !279
  call void @__schedule__(i32 43, i32 427, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !279
  store i8 0, i8* @tco_expect_close, align 1, !dbg !279
  %95 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !280
  call void @__schedule__(i32 44, i32 429, i32 0, i32 0, i8* @tco_write_buf, i32 1), !dbg !280
  %96 = load i8, i8* @tco_write_buf, align 1, !dbg !280
  %97 = icmp eq i8* null, %95, !dbg !280
  br i1 %97, label %if.then2.i8.split.split, label %if.then2.i8.split, !dbg !280

if.then2.i8.split:                                ; preds = %if.then2.i8
  %98 = call i8* @_sym_build_sext(i8* %95, i8 24), !dbg !280
  br label %if.then2.i8.split.split, !dbg !280

if.then2.i8.split.split:                          ; preds = %if.then2.i8.split, %if.then2.i8
  %99 = phi i8* [ null, %if.then2.i8 ], [ %98, %if.then2.i8.split ], !dbg !280
  %conv.i6 = sext i8 %96 to i32, !dbg !280
  %100 = icmp eq i8* null, %99, !dbg !281
  br i1 %100, label %if.then2.i8.split.split.split.split, label %if.then2.i8.split.split.split, !dbg !281

if.then2.i8.split.split.split:                    ; preds = %if.then2.i8.split.split
  %101 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !281
  %102 = call i8* @_sym_build_equal(i8* %99, i8* %101), !dbg !281
  br label %if.then2.i8.split.split.split.split, !dbg !281

if.then2.i8.split.split.split.split:              ; preds = %if.then2.i8.split.split.split, %if.then2.i8.split.split
  %103 = phi i8* [ null, %if.then2.i8.split.split ], [ %102, %if.then2.i8.split.split.split ], !dbg !281
  %cmp.i7 = icmp eq i32 %conv.i6, 86, !dbg !281
  %104 = icmp eq i8* null, %103, !dbg !282
  br i1 %104, label %if.then2.i8.split.split.split.split.split.split, label %if.then2.i8.split.split.split.split.split, !dbg !282

if.then2.i8.split.split.split.split.split:        ; preds = %if.then2.i8.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %103, i1 %cmp.i7, i64 107439952, i32 9, i32 0, i32 429), !dbg !282
  br label %if.then2.i8.split.split.split.split.split.split, !dbg !282

if.then2.i8.split.split.split.split.split.split:  ; preds = %if.then2.i8.split.split.split.split.split, %if.then2.i8.split.split.split.split
  br i1 %cmp.i7, label %if.then4.i9, label %if.end.i10, !dbg !282

if.then4.i9:                                      ; preds = %if.then2.i8.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107440544), !dbg !283
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !283
  call void @__schedule__(i32 45, i32 430, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !283
  store i8 42, i8* @tco_expect_close, align 1, !dbg !283
  br label %if.end.i10, !dbg !284

if.end.i10:                                       ; preds = %if.then4.i9, %if.then2.i8.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107440064), !dbg !285
  br label %if.end5.i11, !dbg !285

if.end5.i11:                                      ; preds = %if.end.i10, %if.then.i5.split.split.split.split
  call void @_sym_notify_basic_block(i64 107440304), !dbg !286
  br label %i8xx_tco_write.exit12, !dbg !286

i8xx_tco_write.exit12:                            ; preds = %if.end5.i11, %do.end.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107438368), !dbg !287
  %105 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !287
  call void @__schedule__(i32 46, i32 276, i32 0, i32 0, i8* @tco1_rld, i32 1), !dbg !287
  %106 = load i8, i8* @tco1_rld, align 1, !dbg !287
  %107 = icmp eq i8* null, %105, !dbg !287
  br i1 %107, label %i8xx_tco_write.exit12.split.split, label %i8xx_tco_write.exit12.split, !dbg !287

i8xx_tco_write.exit12.split:                      ; preds = %i8xx_tco_write.exit12
  %108 = call i8* @_sym_build_sext(i8* %105, i8 24), !dbg !287
  br label %i8xx_tco_write.exit12.split.split, !dbg !287

i8xx_tco_write.exit12.split.split:                ; preds = %i8xx_tco_write.exit12.split, %i8xx_tco_write.exit12
  %109 = phi i8* [ null, %i8xx_tco_write.exit12 ], [ %108, %i8xx_tco_write.exit12.split ], !dbg !287
  %conv.i14 = sext i8 %106 to i32, !dbg !287
  %110 = bitcast i32* %v.addr.i15 to i8*
  %111 = bitcast i32* %l.addr.i16 to i8*
  %112 = ptrtoint i32* %v.addr.i15 to i64
  call void @_sym_write_memory(i64 %112, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i15, align 4
  %113 = ptrtoint i32* %l.addr.i16 to i64
  call void @_sym_write_memory(i64 %113, i64 4, i8* %109, i1 true)
  store i32 %conv.i14, i32* %l.addr.i16, align 4
  %114 = ptrtoint i32* %v.addr.i15 to i64, !dbg !289
  %115 = call i8* @_sym_read_memory(i64 %114, i64 4, i1 true), !dbg !289
  %116 = bitcast i32* %v.addr.i15 to i8*, !dbg !289
  call void @__schedule__(i32 47, i32 152, i32 0, i32 0, i8* %116, i32 4), !dbg !289
  %117 = load i32, i32* %v.addr.i15, align 4, !dbg !289
  %118 = ptrtoint i32* %l.addr.i16 to i64, !dbg !291
  call void @_sym_write_memory(i64 %118, i64 4, i8* %115, i1 true), !dbg !291
  %119 = bitcast i32* %l.addr.i16 to i8*, !dbg !291
  call void @__schedule__(i32 48, i32 152, i32 0, i32 1, i8* %119, i32 4), !dbg !291
  store i32 %117, i32* %l.addr.i16, align 4, !dbg !291
  %120 = bitcast i32* %v.addr.i15 to i8*, !dbg !292
  %121 = bitcast i32* %l.addr.i16 to i8*, !dbg !292
  %122 = bitcast i32* %len.addr.i2 to i8*, !dbg !293
  %123 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !294
  call void @__schedule__(i32 49, i32 795, i32 0, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !294
  %124 = load i32, i32* @cnt3, align 4, !dbg !294
  %125 = icmp eq i8* null, %123, !dbg !294
  br i1 %125, label %i8xx_tco_write.exit12.split.split.split.split, label %i8xx_tco_write.exit12.split.split.split, !dbg !294

i8xx_tco_write.exit12.split.split.split:          ; preds = %i8xx_tco_write.exit12.split.split
  %126 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !294
  %127 = call i8* @_sym_build_add(i8* %123, i8* %126), !dbg !294
  br label %i8xx_tco_write.exit12.split.split.split.split, !dbg !294

i8xx_tco_write.exit12.split.split.split.split:    ; preds = %i8xx_tco_write.exit12.split.split.split, %i8xx_tco_write.exit12.split.split
  %128 = phi i8* [ null, %i8xx_tco_write.exit12.split.split ], [ %127, %i8xx_tco_write.exit12.split.split.split ], !dbg !294
  %inc.i = add nsw i32 %124, 1, !dbg !294
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %128, i1 true), !dbg !294
  call void @__schedule__(i32 50, i32 795, i32 0, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !294
  store i32 %inc.i, i32* @cnt3, align 4, !dbg !294
  %129 = bitcast i32* %callId.addr.i to i8*, !dbg !295
  call void @__schedule__(i32 -1, i32 786, i32 0, i32 3, i8* null, i32 -1), !dbg !296
  ret void, !dbg !296
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer1_isr(i32 %callId) #0 !dbg !274 {
entry:
  %callId.addr = alloca i32, align 4
  store i32 %callId, i32* %callId.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %callId.addr, metadata !297, metadata !DIExpression()), !dbg !298
  call void @i8xx_tco_write(i32 0), !dbg !299
  %0 = load i32, i32* @cnt3, align 4, !dbg !300
  %inc = add nsw i32 %0, 1, !dbg !300
  store i32 %inc, i32* @cnt3, align 4, !dbg !300
  ret void, !dbg !301
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr2() #0 !dbg !302 {
entry:
  call void @_sym_notify_basic_block(i64 107242496)
  %v.addr.i = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 0, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !303
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !303
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !303
  call void @__schedule__(i32 51, i32 423, i32 1, i32 0, i8* %4, i32 4), !dbg !303
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !303
  %6 = icmp eq i8* null, %3, !dbg !303
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !303

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !303
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !303
  br label %entry.split.split, !dbg !303

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !303
  %tobool.i = icmp ne i32 %5, 0, !dbg !303
  %10 = icmp eq i8* null, %9, !dbg !305
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !305

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 107450160, i32 10, i32 1, i32 423), !dbg !305
  br label %entry.split.split.split.split, !dbg !305

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !305

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 107450528), !dbg !306
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !306
  call void @__schedule__(i32 52, i32 424, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !306
  %12 = load i32, i32* @nowayout, align 4, !dbg !306
  %13 = icmp eq i8* null, %11, !dbg !306
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !306

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !306
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !306
  br label %if.then.i.split.split, !dbg !306

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !306
  %tobool1.i = icmp ne i32 %12, 0, !dbg !306
  %17 = icmp eq i8* null, %16, !dbg !307
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !307

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 107451056, i32 11, i32 1, i32 424), !dbg !307
  br label %if.then.i.split.split.split.split, !dbg !307

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !307

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 107451136), !dbg !308
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !308
  call void @__schedule__(i32 53, i32 427, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !308
  store i8 0, i8* @tco_expect_close, align 1, !dbg !308
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !309
  call void @__schedule__(i32 54, i32 429, i32 1, i32 0, i8* @tco_write_buf, i32 1), !dbg !309
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !309
  %20 = icmp eq i8* null, %18, !dbg !309
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !309

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !309
  br label %if.then2.i.split.split, !dbg !309

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !309
  %conv.i = sext i8 %19 to i32, !dbg !309
  %23 = icmp eq i8* null, %22, !dbg !310
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !310

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !310
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !310
  br label %if.then2.i.split.split.split.split, !dbg !310

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !310
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !310
  %27 = icmp eq i8* null, %26, !dbg !311
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !311

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 107451872, i32 12, i32 1, i32 429), !dbg !311
  br label %if.then2.i.split.split.split.split.split.split, !dbg !311

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !311

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107452464), !dbg !312
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !312
  call void @__schedule__(i32 55, i32 430, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !312
  store i8 42, i8* @tco_expect_close, align 1, !dbg !312
  br label %if.end.i, !dbg !313

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 107451984), !dbg !314
  br label %if.end5.i, !dbg !314

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 107452224), !dbg !315
  br label %i8xx_tco_write.exit, !dbg !315

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 107421088), !dbg !316
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !316
  call void @__schedule__(i32 56, i32 276, i32 1, i32 0, i8* @tco1_rld, i32 1), !dbg !316
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !316
  %30 = icmp eq i8* null, %28, !dbg !316
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !316

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !316
  br label %i8xx_tco_write.exit.split.split, !dbg !316

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !316
  %conv.i1 = sext i8 %29 to i32, !dbg !316
  %33 = bitcast i32* %v.addr.i to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i1, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i to i64, !dbg !318
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !318
  %39 = bitcast i32* %v.addr.i to i8*, !dbg !318
  call void @__schedule__(i32 57, i32 152, i32 1, i32 0, i8* %39, i32 4), !dbg !318
  %40 = load i32, i32* %v.addr.i, align 4, !dbg !318
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !320
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !320
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !320
  call void @__schedule__(i32 58, i32 152, i32 1, i32 1, i8* %42, i32 4), !dbg !320
  store i32 %40, i32* %l.addr.i, align 4, !dbg !320
  %43 = bitcast i32* %v.addr.i to i8*, !dbg !321
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !321
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !322
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !323
  call void @__schedule__(i32 59, i32 805, i32 1, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !323
  %47 = load i32, i32* @cnt4, align 4, !dbg !323
  %48 = icmp eq i8* null, %46, !dbg !323
  br i1 %48, label %i8xx_tco_write.exit.split.split.split.split, label %i8xx_tco_write.exit.split.split.split, !dbg !323

i8xx_tco_write.exit.split.split.split:            ; preds = %i8xx_tco_write.exit.split.split
  %49 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !323
  %50 = call i8* @_sym_build_add(i8* %46, i8* %49), !dbg !323
  br label %i8xx_tco_write.exit.split.split.split.split, !dbg !323

i8xx_tco_write.exit.split.split.split.split:      ; preds = %i8xx_tco_write.exit.split.split.split, %i8xx_tco_write.exit.split.split
  %51 = phi i8* [ null, %i8xx_tco_write.exit.split.split ], [ %50, %i8xx_tco_write.exit.split.split.split ], !dbg !323
  %inc = add nsw i32 %47, 1, !dbg !323
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %51, i1 true), !dbg !323
  call void @__schedule__(i32 60, i32 805, i32 1, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !323
  store i32 %inc, i32* @cnt4, align 4, !dbg !323
  call void @__schedule__(i32 -1, i32 808, i32 1, i32 3, i8* null, i32 -1), !dbg !324
  ret void, !dbg !324
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer3(i8* %unused) #0 !dbg !325 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !328, metadata !DIExpression()), !dbg !329
  br label %while.body, !dbg !330

while.body:                                       ; preds = %while.body, %entry
  call void @i8xx_tco_write(i32 0), !dbg !331
  br label %while.body, !dbg !330, !llvm.loop !333
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer4(i8* %unused) #0 !dbg !335 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !336, metadata !DIExpression()), !dbg !337
  br label %while.body, !dbg !338

while.body:                                       ; preds = %while.body, %entry
  call void @i8xx_tco_write(i32 0), !dbg !339
  br label %while.body, !dbg !338, !llvm.loop !341
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer5(i8* %unused) #0 !dbg !343 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !344, metadata !DIExpression()), !dbg !345
  call void @i8xx_tco_write(i32 0), !dbg !346
  ret i8* null, !dbg !347
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer6(i8* %unused) #0 !dbg !348 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !349, metadata !DIExpression()), !dbg !350
  call void @i8xx_tco_write(i32 0), !dbg !351
  ret i8* null, !dbg !352
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer7(i8* %unused) #0 !dbg !353 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !354, metadata !DIExpression()), !dbg !355
  call void @i8xx_tco_write(i32 0), !dbg !356
  ret i8* null, !dbg !357
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer8(i8* %unused) #0 !dbg !358 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !359, metadata !DIExpression()), !dbg !360
  call void @i8xx_tco_write(i32 0), !dbg !361
  ret i8* null, !dbg !362
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer9(i8* %unused) #0 !dbg !363 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !364, metadata !DIExpression()), !dbg !365
  call void @i8xx_tco_write(i32 0), !dbg !366
  ret i8* null, !dbg !367
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer10(i8* %unused) #0 !dbg !368 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !369, metadata !DIExpression()), !dbg !370
  call void @i8xx_tco_write(i32 0), !dbg !371
  ret i8* null, !dbg !372
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer11(i8* %unused) #0 !dbg !373 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !374, metadata !DIExpression()), !dbg !375
  call void @i8xx_tco_write(i32 0), !dbg !376
  ret i8* null, !dbg !377
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer12(i8* %unused) #0 !dbg !378 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !379, metadata !DIExpression()), !dbg !380
  call void @i8xx_tco_write(i32 0), !dbg !381
  ret i8* null, !dbg !382
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer13(i8* %unused) #0 !dbg !383 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !384, metadata !DIExpression()), !dbg !385
  call void @i8xx_tco_write(i32 0), !dbg !386
  ret i8* null, !dbg !387
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer14(i8* %unused) #0 !dbg !388 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !389, metadata !DIExpression()), !dbg !390
  call void @i8xx_tco_write(i32 0), !dbg !391
  ret i8* null, !dbg !392
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer15(i8* %unused) #0 !dbg !393 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !394, metadata !DIExpression()), !dbg !395
  call void @i8xx_tco_write(i32 0), !dbg !396
  ret i8* null, !dbg !397
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer16(i8* %unused) #0 !dbg !398 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !399, metadata !DIExpression()), !dbg !400
  call void @i8xx_tco_write(i32 0), !dbg !401
  ret i8* null, !dbg !402
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer17(i8* %unused) #0 !dbg !403 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !404, metadata !DIExpression()), !dbg !405
  call void @i8xx_tco_write(i32 0), !dbg !406
  ret i8* null, !dbg !407
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer18(i8* %unused) #0 !dbg !408 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !409, metadata !DIExpression()), !dbg !410
  call void @i8xx_tco_write(i32 0), !dbg !411
  ret i8* null, !dbg !412
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer19(i8* %unused) #0 !dbg !413 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !414, metadata !DIExpression()), !dbg !415
  call void @i8xx_tco_write(i32 0), !dbg !416
  ret i8* null, !dbg !417
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer20(i8* %unused) #0 !dbg !418 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !419, metadata !DIExpression()), !dbg !420
  call void @i8xx_tco_write(i32 0), !dbg !421
  ret i8* null, !dbg !422
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer21(i8* %unused) #0 !dbg !423 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !424, metadata !DIExpression()), !dbg !425
  call void @i8xx_tco_write(i32 0), !dbg !426
  ret i8* null, !dbg !427
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer22(i8* %unused) #0 !dbg !428 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !429, metadata !DIExpression()), !dbg !430
  call void @i8xx_tco_write(i32 0), !dbg !431
  ret i8* null, !dbg !432
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer23(i8* %unused) #0 !dbg !433 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !434, metadata !DIExpression()), !dbg !435
  call void @i8xx_tco_write(i32 0), !dbg !436
  ret i8* null, !dbg !437
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer24(i8* %unused) #0 !dbg !438 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !439, metadata !DIExpression()), !dbg !440
  call void @i8xx_tco_write(i32 0), !dbg !441
  ret i8* null, !dbg !442
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer25(i8* %unused) #0 !dbg !443 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !444, metadata !DIExpression()), !dbg !445
  call void @i8xx_tco_write(i32 0), !dbg !446
  ret i8* null, !dbg !447
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer26(i8* %unused) #0 !dbg !448 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !449, metadata !DIExpression()), !dbg !450
  call void @i8xx_tco_write(i32 0), !dbg !451
  ret i8* null, !dbg !452
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer27(i8* %unused) #0 !dbg !453 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !454, metadata !DIExpression()), !dbg !455
  call void @i8xx_tco_write(i32 0), !dbg !456
  ret i8* null, !dbg !457
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer28(i8* %unused) #0 !dbg !458 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !459, metadata !DIExpression()), !dbg !460
  call void @i8xx_tco_write(i32 0), !dbg !461
  ret i8* null, !dbg !462
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer29(i8* %unused) #0 !dbg !463 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !464, metadata !DIExpression()), !dbg !465
  call void @i8xx_tco_write(i32 0), !dbg !466
  ret i8* null, !dbg !467
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer30(i8* %unused) #0 !dbg !468 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !469, metadata !DIExpression()), !dbg !470
  call void @i8xx_tco_write(i32 0), !dbg !471
  ret i8* null, !dbg !472
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !473 {
entry:
  call void @_sym_notify_basic_block(i64 107305664), !dbg !474
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !474
  store i8 0, i8* @tco_expect_close, align 1, !dbg !474
  ret void, !dbg !475
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !476 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i8 0, i8* @tco_expect_close, align 1, !dbg !479
  ret i32 0, !dbg !480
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
  store i32 30, i32* @heartbeat, align 4
  store i32 0, i32* @nowayout, align 4
  store i8 0, i8* @tco1_rld, align 1
  store i32 0, i32* @tco_lock, align 4
  store i8 0, i8* @tco_expect_close, align 1
  store i64 0, i64* @timer_alive, align 8
  store i8 0, i8* @tco_write_buf, align 1
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @ACPIBASE, align 4
  store i32 0, i32* @tco1_cnt_b0, align 4
  store i32 0, i32* @tco1_cnt_b1, align 4
  store i32 0, i32* @tco1_cnt_b2, align 4
  store i32 0, i32* @tco1_cnt_b3, align 4
  store i32 0, i32* @tco1_cnt_b4, align 4
  store i32 0, i32* @tco1_cnt_b5, align 4
  store i32 0, i32* @tco1_cnt_b6, align 4
  store i32 0, i32* @tco1_cnt_b7, align 4
  store i32 0, i32* @cnt5, align 4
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
!llvm.module.flags = !{!52, !53, !54}
!llvm.ident = !{!55}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "heartbeat", scope: !2, file: !3, line: 177, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !7, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "i8xx_tco_2.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AS_NI/i8xx_tco_2")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!7 = !{!0, !8, !11, !14, !16, !19, !22, !24, !26, !28, !30, !32, !34, !36, !38, !40, !42, !44, !46, !48, !50}
!8 = !DIGlobalVariableExpression(var: !9, expr: !DIExpression())
!9 = distinct !DIGlobalVariable(name: "nowayout", scope: !2, file: !3, line: 185, type: !10, isLocal: false, isDefinition: true)
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "ACPIBASE", scope: !2, file: !3, line: 109, type: !13, isLocal: false, isDefinition: true)
!13 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(name: "tco_lock", scope: !2, file: !3, line: 112, type: !10, isLocal: false, isDefinition: true)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression())
!17 = distinct !DIGlobalVariable(name: "timer_alive", scope: !2, file: !3, line: 113, type: !18, isLocal: false, isDefinition: true)
!18 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "tco_expect_close", scope: !2, file: !3, line: 114, type: !21, isLocal: false, isDefinition: true)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(name: "tco_write_buf", scope: !2, file: !3, line: 119, type: !21, isLocal: false, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "tco1_rld", scope: !2, file: !3, line: 122, type: !21, isLocal: false, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(name: "tco1_cnt_b0", scope: !2, file: !3, line: 166, type: !10, isLocal: false, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(name: "tco1_cnt_b1", scope: !2, file: !3, line: 167, type: !10, isLocal: false, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(name: "tco1_cnt_b2", scope: !2, file: !3, line: 168, type: !10, isLocal: false, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(name: "tco1_cnt_b3", scope: !2, file: !3, line: 169, type: !10, isLocal: false, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "tco1_cnt_b4", scope: !2, file: !3, line: 170, type: !10, isLocal: false, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "tco1_cnt_b5", scope: !2, file: !3, line: 171, type: !10, isLocal: false, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "tco1_cnt_b6", scope: !2, file: !3, line: 172, type: !10, isLocal: false, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "tco1_cnt_b7", scope: !2, file: !3, line: 173, type: !10, isLocal: false, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 733, type: !10, isLocal: false, isDefinition: true)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 733, type: !10, isLocal: false, isDefinition: true)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 733, type: !10, isLocal: false, isDefinition: true)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(name: "cnt4", scope: !2, file: !3, line: 733, type: !10, isLocal: false, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(name: "cnt5", scope: !2, file: !3, line: 733, type: !10, isLocal: false, isDefinition: true)
!52 = !{i32 7, !"Dwarf Version", i32 4}
!53 = !{i32 2, !"Debug Info Version", i32 3}
!54 = !{i32 1, !"wchar_size", i32 4}
!55 = !{!"clang version 12.0.1"}
!56 = distinct !DISubprogram(name: "spin_lock", scope: !3, file: !3, line: 136, type: !57, scopeLine: 136, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!57 = !DISubroutineType(types: !58)
!58 = !{null, !10}
!59 = !DILocalVariable(name: "l", arg: 1, scope: !56, file: !3, line: 136, type: !10)
!60 = !DILocation(line: 136, column: 20, scope: !56)
!61 = !DILocation(line: 137, column: 2, scope: !56)
!62 = !DILocation(line: 138, column: 3, scope: !63)
!63 = distinct !DILexicalBlock(scope: !56, file: !3, line: 137, column: 5)
!64 = !DILocation(line: 138, column: 10, scope: !63)
!65 = distinct !{!65, !62, !66, !67}
!66 = !DILocation(line: 138, column: 28, scope: !63)
!67 = !{!"llvm.loop.mustprogress"}
!68 = !DILocation(line: 139, column: 2, scope: !63)
!69 = !DILocation(line: 140, column: 1, scope: !56)
!70 = distinct !DISubprogram(name: "spin_unlock", scope: !3, file: !3, line: 143, type: !57, scopeLine: 143, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!71 = !DILocalVariable(name: "l", arg: 1, scope: !70, file: !3, line: 143, type: !10)
!72 = !DILocation(line: 143, column: 22, scope: !70)
!73 = !DILocation(line: 144, column: 3, scope: !70)
!74 = !DILocation(line: 145, column: 7, scope: !75)
!75 = distinct !DILexicalBlock(scope: !70, file: !3, line: 144, column: 6)
!76 = !DILocation(line: 146, column: 3, scope: !75)
!77 = !DILocation(line: 147, column: 1, scope: !70)
!78 = distinct !DISubprogram(name: "outb", scope: !3, file: !3, line: 150, type: !79, scopeLine: 150, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!79 = !DISubroutineType(types: !80)
!80 = !{null, !10, !10}
!81 = !DILocalVariable(name: "v", arg: 1, scope: !78, file: !3, line: 150, type: !10)
!82 = !DILocation(line: 150, column: 15, scope: !78)
!83 = !DILocalVariable(name: "l", arg: 2, scope: !78, file: !3, line: 150, type: !10)
!84 = !DILocation(line: 150, column: 22, scope: !78)
!85 = !DILocation(line: 151, column: 3, scope: !78)
!86 = !DILocation(line: 152, column: 9, scope: !87)
!87 = distinct !DILexicalBlock(scope: !78, file: !3, line: 151, column: 6)
!88 = !DILocation(line: 152, column: 7, scope: !87)
!89 = !DILocation(line: 153, column: 3, scope: !87)
!90 = !DILocation(line: 154, column: 1, scope: !78)
!91 = distinct !DISubprogram(name: "clear_bit", scope: !3, file: !3, line: 160, type: !79, scopeLine: 160, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!92 = !DILocalVariable(name: "unused", arg: 1, scope: !91, file: !3, line: 160, type: !10)
!93 = !DILocation(line: 160, column: 20, scope: !91)
!94 = !DILocalVariable(name: "v", arg: 2, scope: !91, file: !3, line: 160, type: !10)
!95 = !DILocation(line: 160, column: 32, scope: !91)
!96 = !DILocation(line: 161, column: 3, scope: !91)
!97 = !DILocation(line: 162, column: 7, scope: !98)
!98 = distinct !DILexicalBlock(scope: !91, file: !3, line: 161, column: 6)
!99 = !DILocation(line: 163, column: 3, scope: !98)
!100 = !DILocation(line: 164, column: 1, scope: !91)
!101 = distinct !DISubprogram(name: "seconds_to_ticks", scope: !3, file: !3, line: 192, type: !102, scopeLine: 193, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!102 = !DISubroutineType(types: !103)
!103 = !{!104, !10}
!104 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!105 = !DILocalVariable(name: "seconds", arg: 1, scope: !101, file: !3, line: 192, type: !10)
!106 = !DILocation(line: 192, column: 36, scope: !101)
!107 = !DILocation(line: 196, column: 10, scope: !101)
!108 = !DILocation(line: 196, column: 18, scope: !101)
!109 = !DILocation(line: 196, column: 24, scope: !101)
!110 = !DILocation(line: 196, column: 9, scope: !101)
!111 = !DILocation(line: 196, column: 2, scope: !101)
!112 = distinct !DISubprogram(name: "tco_timer_keepalive", scope: !3, file: !3, line: 272, type: !113, scopeLine: 272, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!113 = !DISubroutineType(types: !114)
!114 = !{null}
!115 = !DILocation(line: 273, column: 3, scope: !112)
!116 = !DILocation(line: 276, column: 16, scope: !117)
!117 = distinct !DILexicalBlock(scope: !112, file: !3, line: 273, column: 6)
!118 = !DILocation(line: 276, column: 5, scope: !117)
!119 = !DILocation(line: 278, column: 3, scope: !117)
!120 = !DILocation(line: 279, column: 1, scope: !112)
!121 = distinct !DISubprogram(name: "tco_timer_set_heartbeat", scope: !3, file: !3, line: 281, type: !122, scopeLine: 282, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!122 = !DISubroutineType(types: !123)
!123 = !{!10, !10}
!124 = !DILocalVariable(name: "t", arg: 1, scope: !121, file: !3, line: 281, type: !10)
!125 = !DILocation(line: 281, column: 34, scope: !121)
!126 = !DILocalVariable(name: "val", scope: !121, file: !3, line: 283, type: !104)
!127 = !DILocation(line: 283, column: 16, scope: !121)
!128 = !DILocalVariable(name: "tmrval", scope: !121, file: !3, line: 284, type: !104)
!129 = !DILocation(line: 284, column: 16, scope: !121)
!130 = !DILocation(line: 286, column: 28, scope: !121)
!131 = !DILocation(line: 286, column: 11, scope: !121)
!132 = !DILocation(line: 286, column: 9, scope: !121)
!133 = !DILocation(line: 289, column: 6, scope: !134)
!134 = distinct !DILexicalBlock(scope: !121, file: !3, line: 289, column: 6)
!135 = !DILocation(line: 289, column: 13, scope: !134)
!136 = !DILocation(line: 289, column: 20, scope: !134)
!137 = !DILocation(line: 289, column: 23, scope: !134)
!138 = !DILocation(line: 289, column: 30, scope: !134)
!139 = !DILocation(line: 289, column: 6, scope: !121)
!140 = !DILocation(line: 290, column: 3, scope: !134)
!141 = !DILocation(line: 293, column: 12, scope: !121)
!142 = !DILocation(line: 293, column: 2, scope: !121)
!143 = !DILocation(line: 294, column: 6, scope: !121)
!144 = !DILocation(line: 295, column: 6, scope: !121)
!145 = !DILocation(line: 296, column: 9, scope: !121)
!146 = !DILocation(line: 296, column: 6, scope: !121)
!147 = !DILocation(line: 299, column: 6, scope: !121)
!148 = !DILocation(line: 300, column: 14, scope: !121)
!149 = !DILocation(line: 300, column: 2, scope: !121)
!150 = !DILocation(line: 302, column: 7, scope: !151)
!151 = distinct !DILexicalBlock(scope: !121, file: !3, line: 302, column: 6)
!152 = !DILocation(line: 302, column: 11, scope: !151)
!153 = !DILocation(line: 302, column: 22, scope: !151)
!154 = !DILocation(line: 302, column: 19, scope: !151)
!155 = !DILocation(line: 302, column: 6, scope: !121)
!156 = !DILocation(line: 303, column: 3, scope: !151)
!157 = !DILocation(line: 305, column: 14, scope: !121)
!158 = !DILocation(line: 305, column: 12, scope: !121)
!159 = !DILocation(line: 306, column: 2, scope: !121)
!160 = !DILocation(line: 307, column: 1, scope: !121)
!161 = distinct !DISubprogram(name: "i8xx_tco_release", scope: !3, file: !3, line: 365, type: !113, scopeLine: 365, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!162 = !DILocation(line: 366, column: 3, scope: !161)
!163 = !DILocation(line: 370, column: 6, scope: !164)
!164 = distinct !DILexicalBlock(scope: !165, file: !3, line: 370, column: 6)
!165 = distinct !DILexicalBlock(scope: !161, file: !3, line: 366, column: 6)
!166 = !DILocation(line: 370, column: 23, scope: !164)
!167 = !DILocation(line: 370, column: 6, scope: !165)
!168 = !DILocation(line: 372, column: 5, scope: !169)
!169 = distinct !DILexicalBlock(scope: !164, file: !3, line: 370, column: 30)
!170 = !DILocation(line: 375, column: 7, scope: !171)
!171 = distinct !DILexicalBlock(scope: !172, file: !3, line: 375, column: 7)
!172 = distinct !DILexicalBlock(scope: !173, file: !3, line: 375, column: 7)
!173 = distinct !DILexicalBlock(scope: !164, file: !3, line: 372, column: 12)
!174 = !DILocation(line: 378, column: 18, scope: !165)
!175 = !DILocation(line: 378, column: 5, scope: !165)
!176 = !DILocation(line: 379, column: 22, scope: !165)
!177 = !DILocation(line: 380, column: 3, scope: !165)
!178 = !DILocation(line: 381, column: 1, scope: !161)
!179 = distinct !DISubprogram(name: "i8xx_tco_write", scope: !3, file: !3, line: 421, type: !57, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!180 = !DILocalVariable(name: "len", arg: 1, scope: !179, file: !3, line: 421, type: !10)
!181 = !DILocation(line: 421, column: 25, scope: !179)
!182 = !DILocation(line: 422, column: 3, scope: !179)
!183 = !DILocation(line: 423, column: 9, scope: !184)
!184 = distinct !DILexicalBlock(scope: !185, file: !3, line: 423, column: 9)
!185 = distinct !DILexicalBlock(scope: !179, file: !3, line: 422, column: 6)
!186 = !DILocation(line: 423, column: 9, scope: !185)
!187 = !DILocation(line: 424, column: 12, scope: !188)
!188 = distinct !DILexicalBlock(scope: !189, file: !3, line: 424, column: 11)
!189 = distinct !DILexicalBlock(scope: !184, file: !3, line: 423, column: 14)
!190 = !DILocation(line: 424, column: 11, scope: !189)
!191 = !DILocation(line: 427, column: 26, scope: !192)
!192 = distinct !DILexicalBlock(scope: !188, file: !3, line: 424, column: 22)
!193 = !DILocation(line: 429, column: 13, scope: !194)
!194 = distinct !DILexicalBlock(scope: !192, file: !3, line: 429, column: 13)
!195 = !DILocation(line: 429, column: 27, scope: !194)
!196 = !DILocation(line: 429, column: 13, scope: !192)
!197 = !DILocation(line: 430, column: 28, scope: !198)
!198 = distinct !DILexicalBlock(scope: !194, file: !3, line: 429, column: 35)
!199 = !DILocation(line: 431, column: 9, scope: !198)
!200 = !DILocation(line: 432, column: 7, scope: !192)
!201 = !DILocation(line: 433, column: 5, scope: !189)
!202 = !DILocation(line: 434, column: 6, scope: !185)
!203 = !DILocation(line: 435, column: 3, scope: !185)
!204 = !DILocation(line: 436, column: 1, scope: !179)
!205 = distinct !DISubprogram(name: "task_main", scope: !3, file: !3, line: 742, type: !113, scopeLine: 743, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!206 = !DILocation(line: 750, column: 23, scope: !205)
!207 = !DILocation(line: 423, column: 9, scope: !184, inlinedAt: !208)
!208 = distinct !DILocation(line: 751, column: 9, scope: !205)
!209 = !DILocation(line: 423, column: 9, scope: !185, inlinedAt: !208)
!210 = !DILocation(line: 424, column: 12, scope: !188, inlinedAt: !208)
!211 = !DILocation(line: 424, column: 11, scope: !189, inlinedAt: !208)
!212 = !DILocation(line: 427, column: 26, scope: !192, inlinedAt: !208)
!213 = !DILocation(line: 429, column: 13, scope: !194, inlinedAt: !208)
!214 = !DILocation(line: 429, column: 27, scope: !194, inlinedAt: !208)
!215 = !DILocation(line: 429, column: 13, scope: !192, inlinedAt: !208)
!216 = !DILocation(line: 430, column: 28, scope: !198, inlinedAt: !208)
!217 = !DILocation(line: 431, column: 9, scope: !198, inlinedAt: !208)
!218 = !DILocation(line: 432, column: 7, scope: !192, inlinedAt: !208)
!219 = !DILocation(line: 433, column: 5, scope: !189, inlinedAt: !208)
!220 = !DILocation(line: 276, column: 16, scope: !117, inlinedAt: !221)
!221 = distinct !DILocation(line: 434, column: 6, scope: !185, inlinedAt: !208)
!222 = !DILocation(line: 152, column: 9, scope: !87, inlinedAt: !223)
!223 = distinct !DILocation(line: 276, column: 5, scope: !117, inlinedAt: !221)
!224 = !DILocation(line: 152, column: 7, scope: !87, inlinedAt: !223)
!225 = !DILocation(line: 154, column: 1, scope: !78, inlinedAt: !223)
!226 = !DILocation(line: 436, column: 1, scope: !179, inlinedAt: !208)
!227 = !DILocation(line: 752, column: 26, scope: !205)
!228 = !DILocation(line: 754, column: 13, scope: !205)
!229 = !DILocation(line: 757, column: 1, scope: !205)
!230 = distinct !DISubprogram(name: "isr1", scope: !3, file: !3, line: 760, type: !113, scopeLine: 761, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!231 = !DILocation(line: 763, column: 23, scope: !230)
!232 = !DILocation(line: 423, column: 9, scope: !184, inlinedAt: !233)
!233 = distinct !DILocation(line: 764, column: 9, scope: !230)
!234 = !DILocation(line: 423, column: 9, scope: !185, inlinedAt: !233)
!235 = !DILocation(line: 424, column: 12, scope: !188, inlinedAt: !233)
!236 = !DILocation(line: 424, column: 11, scope: !189, inlinedAt: !233)
!237 = !DILocation(line: 427, column: 26, scope: !192, inlinedAt: !233)
!238 = !DILocation(line: 429, column: 13, scope: !194, inlinedAt: !233)
!239 = !DILocation(line: 429, column: 27, scope: !194, inlinedAt: !233)
!240 = !DILocation(line: 429, column: 13, scope: !192, inlinedAt: !233)
!241 = !DILocation(line: 430, column: 28, scope: !198, inlinedAt: !233)
!242 = !DILocation(line: 431, column: 9, scope: !198, inlinedAt: !233)
!243 = !DILocation(line: 432, column: 7, scope: !192, inlinedAt: !233)
!244 = !DILocation(line: 433, column: 5, scope: !189, inlinedAt: !233)
!245 = !DILocation(line: 276, column: 16, scope: !117, inlinedAt: !246)
!246 = distinct !DILocation(line: 434, column: 6, scope: !185, inlinedAt: !233)
!247 = !DILocation(line: 152, column: 9, scope: !87, inlinedAt: !248)
!248 = distinct !DILocation(line: 276, column: 5, scope: !117, inlinedAt: !246)
!249 = !DILocation(line: 152, column: 7, scope: !87, inlinedAt: !248)
!250 = !DILocation(line: 154, column: 1, scope: !78, inlinedAt: !248)
!251 = !DILocation(line: 436, column: 1, scope: !179, inlinedAt: !233)
!252 = !DILocation(line: 765, column: 26, scope: !230)
!253 = !DILocation(line: 767, column: 3, scope: !230)
!254 = !DILocation(line: 771, column: 8, scope: !255)
!255 = distinct !DILexicalBlock(scope: !256, file: !3, line: 771, column: 8)
!256 = distinct !DILexicalBlock(scope: !230, file: !3, line: 767, column: 6)
!257 = !DILocation(line: 771, column: 25, scope: !255)
!258 = !DILocation(line: 771, column: 8, scope: !256)
!259 = !DILocation(line: 773, column: 4, scope: !260)
!260 = distinct !DILexicalBlock(scope: !255, file: !3, line: 771, column: 32)
!261 = !DILocation(line: 776, column: 4, scope: !262)
!262 = distinct !DILexicalBlock(scope: !263, file: !3, line: 776, column: 4)
!263 = distinct !DILexicalBlock(scope: !264, file: !3, line: 776, column: 4)
!264 = distinct !DILexicalBlock(scope: !255, file: !3, line: 773, column: 11)
!265 = !DILocation(line: 779, column: 17, scope: !256)
!266 = !DILocation(line: 162, column: 7, scope: !98, inlinedAt: !267)
!267 = distinct !DILocation(line: 779, column: 4, scope: !256)
!268 = !DILocation(line: 164, column: 1, scope: !91, inlinedAt: !267)
!269 = !DILocation(line: 780, column: 21, scope: !256)
!270 = !DILocation(line: 781, column: 3, scope: !256)
!271 = !DILocation(line: 782, column: 13, scope: !230)
!272 = !DILocation(line: 423, column: 9, scope: !184, inlinedAt: !273)
!273 = distinct !DILocation(line: 794, column: 9, scope: !274, inlinedAt: !275)
!274 = distinct !DISubprogram(name: "writer1_isr", scope: !3, file: !3, line: 789, type: !57, scopeLine: 790, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!275 = distinct !DILocation(line: 785, column: 2, scope: !230)
!276 = !DILocation(line: 423, column: 9, scope: !185, inlinedAt: !273)
!277 = !DILocation(line: 424, column: 12, scope: !188, inlinedAt: !273)
!278 = !DILocation(line: 424, column: 11, scope: !189, inlinedAt: !273)
!279 = !DILocation(line: 427, column: 26, scope: !192, inlinedAt: !273)
!280 = !DILocation(line: 429, column: 13, scope: !194, inlinedAt: !273)
!281 = !DILocation(line: 429, column: 27, scope: !194, inlinedAt: !273)
!282 = !DILocation(line: 429, column: 13, scope: !192, inlinedAt: !273)
!283 = !DILocation(line: 430, column: 28, scope: !198, inlinedAt: !273)
!284 = !DILocation(line: 431, column: 9, scope: !198, inlinedAt: !273)
!285 = !DILocation(line: 432, column: 7, scope: !192, inlinedAt: !273)
!286 = !DILocation(line: 433, column: 5, scope: !189, inlinedAt: !273)
!287 = !DILocation(line: 276, column: 16, scope: !117, inlinedAt: !288)
!288 = distinct !DILocation(line: 434, column: 6, scope: !185, inlinedAt: !273)
!289 = !DILocation(line: 152, column: 9, scope: !87, inlinedAt: !290)
!290 = distinct !DILocation(line: 276, column: 5, scope: !117, inlinedAt: !288)
!291 = !DILocation(line: 152, column: 7, scope: !87, inlinedAt: !290)
!292 = !DILocation(line: 154, column: 1, scope: !78, inlinedAt: !290)
!293 = !DILocation(line: 436, column: 1, scope: !179, inlinedAt: !273)
!294 = !DILocation(line: 795, column: 13, scope: !274, inlinedAt: !275)
!295 = !DILocation(line: 798, column: 1, scope: !274, inlinedAt: !275)
!296 = !DILocation(line: 786, column: 1, scope: !230)
!297 = !DILocalVariable(name: "callId", arg: 1, scope: !274, file: !3, line: 789, type: !10)
!298 = !DILocation(line: 789, column: 22, scope: !274)
!299 = !DILocation(line: 794, column: 9, scope: !274)
!300 = !DILocation(line: 795, column: 13, scope: !274)
!301 = !DILocation(line: 798, column: 1, scope: !274)
!302 = distinct !DISubprogram(name: "isr2", scope: !3, file: !3, line: 801, type: !113, scopeLine: 802, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!303 = !DILocation(line: 423, column: 9, scope: !184, inlinedAt: !304)
!304 = distinct !DILocation(line: 804, column: 9, scope: !302)
!305 = !DILocation(line: 423, column: 9, scope: !185, inlinedAt: !304)
!306 = !DILocation(line: 424, column: 12, scope: !188, inlinedAt: !304)
!307 = !DILocation(line: 424, column: 11, scope: !189, inlinedAt: !304)
!308 = !DILocation(line: 427, column: 26, scope: !192, inlinedAt: !304)
!309 = !DILocation(line: 429, column: 13, scope: !194, inlinedAt: !304)
!310 = !DILocation(line: 429, column: 27, scope: !194, inlinedAt: !304)
!311 = !DILocation(line: 429, column: 13, scope: !192, inlinedAt: !304)
!312 = !DILocation(line: 430, column: 28, scope: !198, inlinedAt: !304)
!313 = !DILocation(line: 431, column: 9, scope: !198, inlinedAt: !304)
!314 = !DILocation(line: 432, column: 7, scope: !192, inlinedAt: !304)
!315 = !DILocation(line: 433, column: 5, scope: !189, inlinedAt: !304)
!316 = !DILocation(line: 276, column: 16, scope: !117, inlinedAt: !317)
!317 = distinct !DILocation(line: 434, column: 6, scope: !185, inlinedAt: !304)
!318 = !DILocation(line: 152, column: 9, scope: !87, inlinedAt: !319)
!319 = distinct !DILocation(line: 276, column: 5, scope: !117, inlinedAt: !317)
!320 = !DILocation(line: 152, column: 7, scope: !87, inlinedAt: !319)
!321 = !DILocation(line: 154, column: 1, scope: !78, inlinedAt: !319)
!322 = !DILocation(line: 436, column: 1, scope: !179, inlinedAt: !304)
!323 = !DILocation(line: 805, column: 13, scope: !302)
!324 = !DILocation(line: 808, column: 1, scope: !302)
!325 = distinct !DISubprogram(name: "writer3", scope: !3, file: !3, line: 810, type: !326, scopeLine: 810, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!326 = !DISubroutineType(types: !327)
!327 = !{!6, !6}
!328 = !DILocalVariable(name: "unused", arg: 1, scope: !325, file: !3, line: 810, type: !6)
!329 = !DILocation(line: 810, column: 21, scope: !325)
!330 = !DILocation(line: 811, column: 5, scope: !325)
!331 = !DILocation(line: 812, column: 9, scope: !332)
!332 = distinct !DILexicalBlock(scope: !325, file: !3, line: 811, column: 14)
!333 = distinct !{!333, !330, !334}
!334 = !DILocation(line: 813, column: 5, scope: !325)
!335 = distinct !DISubprogram(name: "writer4", scope: !3, file: !3, line: 817, type: !326, scopeLine: 817, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!336 = !DILocalVariable(name: "unused", arg: 1, scope: !335, file: !3, line: 817, type: !6)
!337 = !DILocation(line: 817, column: 21, scope: !335)
!338 = !DILocation(line: 818, column: 5, scope: !335)
!339 = !DILocation(line: 819, column: 9, scope: !340)
!340 = distinct !DILexicalBlock(scope: !335, file: !3, line: 818, column: 14)
!341 = distinct !{!341, !338, !342}
!342 = !DILocation(line: 820, column: 5, scope: !335)
!343 = distinct !DISubprogram(name: "writer5", scope: !3, file: !3, line: 824, type: !326, scopeLine: 824, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!344 = !DILocalVariable(name: "unused", arg: 1, scope: !343, file: !3, line: 824, type: !6)
!345 = !DILocation(line: 824, column: 21, scope: !343)
!346 = !DILocation(line: 825, column: 3, scope: !343)
!347 = !DILocation(line: 826, column: 3, scope: !343)
!348 = distinct !DISubprogram(name: "writer6", scope: !3, file: !3, line: 829, type: !326, scopeLine: 829, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!349 = !DILocalVariable(name: "unused", arg: 1, scope: !348, file: !3, line: 829, type: !6)
!350 = !DILocation(line: 829, column: 21, scope: !348)
!351 = !DILocation(line: 830, column: 3, scope: !348)
!352 = !DILocation(line: 831, column: 3, scope: !348)
!353 = distinct !DISubprogram(name: "writer7", scope: !3, file: !3, line: 834, type: !326, scopeLine: 834, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!354 = !DILocalVariable(name: "unused", arg: 1, scope: !353, file: !3, line: 834, type: !6)
!355 = !DILocation(line: 834, column: 21, scope: !353)
!356 = !DILocation(line: 835, column: 3, scope: !353)
!357 = !DILocation(line: 836, column: 3, scope: !353)
!358 = distinct !DISubprogram(name: "writer8", scope: !3, file: !3, line: 839, type: !326, scopeLine: 839, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!359 = !DILocalVariable(name: "unused", arg: 1, scope: !358, file: !3, line: 839, type: !6)
!360 = !DILocation(line: 839, column: 21, scope: !358)
!361 = !DILocation(line: 840, column: 3, scope: !358)
!362 = !DILocation(line: 841, column: 3, scope: !358)
!363 = distinct !DISubprogram(name: "writer9", scope: !3, file: !3, line: 844, type: !326, scopeLine: 844, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!364 = !DILocalVariable(name: "unused", arg: 1, scope: !363, file: !3, line: 844, type: !6)
!365 = !DILocation(line: 844, column: 21, scope: !363)
!366 = !DILocation(line: 845, column: 3, scope: !363)
!367 = !DILocation(line: 846, column: 3, scope: !363)
!368 = distinct !DISubprogram(name: "writer10", scope: !3, file: !3, line: 849, type: !326, scopeLine: 849, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!369 = !DILocalVariable(name: "unused", arg: 1, scope: !368, file: !3, line: 849, type: !6)
!370 = !DILocation(line: 849, column: 22, scope: !368)
!371 = !DILocation(line: 850, column: 3, scope: !368)
!372 = !DILocation(line: 851, column: 3, scope: !368)
!373 = distinct !DISubprogram(name: "writer11", scope: !3, file: !3, line: 854, type: !326, scopeLine: 854, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!374 = !DILocalVariable(name: "unused", arg: 1, scope: !373, file: !3, line: 854, type: !6)
!375 = !DILocation(line: 854, column: 22, scope: !373)
!376 = !DILocation(line: 855, column: 3, scope: !373)
!377 = !DILocation(line: 856, column: 3, scope: !373)
!378 = distinct !DISubprogram(name: "writer12", scope: !3, file: !3, line: 859, type: !326, scopeLine: 859, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!379 = !DILocalVariable(name: "unused", arg: 1, scope: !378, file: !3, line: 859, type: !6)
!380 = !DILocation(line: 859, column: 22, scope: !378)
!381 = !DILocation(line: 860, column: 3, scope: !378)
!382 = !DILocation(line: 861, column: 3, scope: !378)
!383 = distinct !DISubprogram(name: "writer13", scope: !3, file: !3, line: 864, type: !326, scopeLine: 864, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!384 = !DILocalVariable(name: "unused", arg: 1, scope: !383, file: !3, line: 864, type: !6)
!385 = !DILocation(line: 864, column: 22, scope: !383)
!386 = !DILocation(line: 865, column: 3, scope: !383)
!387 = !DILocation(line: 866, column: 3, scope: !383)
!388 = distinct !DISubprogram(name: "writer14", scope: !3, file: !3, line: 869, type: !326, scopeLine: 869, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!389 = !DILocalVariable(name: "unused", arg: 1, scope: !388, file: !3, line: 869, type: !6)
!390 = !DILocation(line: 869, column: 22, scope: !388)
!391 = !DILocation(line: 870, column: 3, scope: !388)
!392 = !DILocation(line: 871, column: 3, scope: !388)
!393 = distinct !DISubprogram(name: "writer15", scope: !3, file: !3, line: 874, type: !326, scopeLine: 874, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!394 = !DILocalVariable(name: "unused", arg: 1, scope: !393, file: !3, line: 874, type: !6)
!395 = !DILocation(line: 874, column: 22, scope: !393)
!396 = !DILocation(line: 875, column: 3, scope: !393)
!397 = !DILocation(line: 876, column: 3, scope: !393)
!398 = distinct !DISubprogram(name: "writer16", scope: !3, file: !3, line: 879, type: !326, scopeLine: 879, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!399 = !DILocalVariable(name: "unused", arg: 1, scope: !398, file: !3, line: 879, type: !6)
!400 = !DILocation(line: 879, column: 22, scope: !398)
!401 = !DILocation(line: 880, column: 3, scope: !398)
!402 = !DILocation(line: 881, column: 3, scope: !398)
!403 = distinct !DISubprogram(name: "writer17", scope: !3, file: !3, line: 884, type: !326, scopeLine: 884, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!404 = !DILocalVariable(name: "unused", arg: 1, scope: !403, file: !3, line: 884, type: !6)
!405 = !DILocation(line: 884, column: 22, scope: !403)
!406 = !DILocation(line: 885, column: 3, scope: !403)
!407 = !DILocation(line: 886, column: 3, scope: !403)
!408 = distinct !DISubprogram(name: "writer18", scope: !3, file: !3, line: 889, type: !326, scopeLine: 889, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!409 = !DILocalVariable(name: "unused", arg: 1, scope: !408, file: !3, line: 889, type: !6)
!410 = !DILocation(line: 889, column: 22, scope: !408)
!411 = !DILocation(line: 890, column: 3, scope: !408)
!412 = !DILocation(line: 891, column: 3, scope: !408)
!413 = distinct !DISubprogram(name: "writer19", scope: !3, file: !3, line: 894, type: !326, scopeLine: 894, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!414 = !DILocalVariable(name: "unused", arg: 1, scope: !413, file: !3, line: 894, type: !6)
!415 = !DILocation(line: 894, column: 22, scope: !413)
!416 = !DILocation(line: 895, column: 3, scope: !413)
!417 = !DILocation(line: 896, column: 3, scope: !413)
!418 = distinct !DISubprogram(name: "writer20", scope: !3, file: !3, line: 899, type: !326, scopeLine: 899, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!419 = !DILocalVariable(name: "unused", arg: 1, scope: !418, file: !3, line: 899, type: !6)
!420 = !DILocation(line: 899, column: 22, scope: !418)
!421 = !DILocation(line: 900, column: 3, scope: !418)
!422 = !DILocation(line: 901, column: 3, scope: !418)
!423 = distinct !DISubprogram(name: "writer21", scope: !3, file: !3, line: 904, type: !326, scopeLine: 904, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!424 = !DILocalVariable(name: "unused", arg: 1, scope: !423, file: !3, line: 904, type: !6)
!425 = !DILocation(line: 904, column: 22, scope: !423)
!426 = !DILocation(line: 905, column: 3, scope: !423)
!427 = !DILocation(line: 906, column: 3, scope: !423)
!428 = distinct !DISubprogram(name: "writer22", scope: !3, file: !3, line: 909, type: !326, scopeLine: 909, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!429 = !DILocalVariable(name: "unused", arg: 1, scope: !428, file: !3, line: 909, type: !6)
!430 = !DILocation(line: 909, column: 22, scope: !428)
!431 = !DILocation(line: 910, column: 3, scope: !428)
!432 = !DILocation(line: 911, column: 3, scope: !428)
!433 = distinct !DISubprogram(name: "writer23", scope: !3, file: !3, line: 914, type: !326, scopeLine: 914, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!434 = !DILocalVariable(name: "unused", arg: 1, scope: !433, file: !3, line: 914, type: !6)
!435 = !DILocation(line: 914, column: 22, scope: !433)
!436 = !DILocation(line: 915, column: 3, scope: !433)
!437 = !DILocation(line: 916, column: 3, scope: !433)
!438 = distinct !DISubprogram(name: "writer24", scope: !3, file: !3, line: 919, type: !326, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!439 = !DILocalVariable(name: "unused", arg: 1, scope: !438, file: !3, line: 919, type: !6)
!440 = !DILocation(line: 919, column: 22, scope: !438)
!441 = !DILocation(line: 920, column: 3, scope: !438)
!442 = !DILocation(line: 921, column: 3, scope: !438)
!443 = distinct !DISubprogram(name: "writer25", scope: !3, file: !3, line: 924, type: !326, scopeLine: 924, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!444 = !DILocalVariable(name: "unused", arg: 1, scope: !443, file: !3, line: 924, type: !6)
!445 = !DILocation(line: 924, column: 22, scope: !443)
!446 = !DILocation(line: 925, column: 3, scope: !443)
!447 = !DILocation(line: 926, column: 3, scope: !443)
!448 = distinct !DISubprogram(name: "writer26", scope: !3, file: !3, line: 929, type: !326, scopeLine: 929, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!449 = !DILocalVariable(name: "unused", arg: 1, scope: !448, file: !3, line: 929, type: !6)
!450 = !DILocation(line: 929, column: 22, scope: !448)
!451 = !DILocation(line: 930, column: 3, scope: !448)
!452 = !DILocation(line: 931, column: 3, scope: !448)
!453 = distinct !DISubprogram(name: "writer27", scope: !3, file: !3, line: 934, type: !326, scopeLine: 934, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!454 = !DILocalVariable(name: "unused", arg: 1, scope: !453, file: !3, line: 934, type: !6)
!455 = !DILocation(line: 934, column: 22, scope: !453)
!456 = !DILocation(line: 935, column: 3, scope: !453)
!457 = !DILocation(line: 936, column: 3, scope: !453)
!458 = distinct !DISubprogram(name: "writer28", scope: !3, file: !3, line: 939, type: !326, scopeLine: 939, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!459 = !DILocalVariable(name: "unused", arg: 1, scope: !458, file: !3, line: 939, type: !6)
!460 = !DILocation(line: 939, column: 22, scope: !458)
!461 = !DILocation(line: 940, column: 3, scope: !458)
!462 = !DILocation(line: 941, column: 3, scope: !458)
!463 = distinct !DISubprogram(name: "writer29", scope: !3, file: !3, line: 944, type: !326, scopeLine: 944, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!464 = !DILocalVariable(name: "unused", arg: 1, scope: !463, file: !3, line: 944, type: !6)
!465 = !DILocation(line: 944, column: 22, scope: !463)
!466 = !DILocation(line: 945, column: 3, scope: !463)
!467 = !DILocation(line: 946, column: 3, scope: !463)
!468 = distinct !DISubprogram(name: "writer30", scope: !3, file: !3, line: 949, type: !326, scopeLine: 949, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!469 = !DILocalVariable(name: "unused", arg: 1, scope: !468, file: !3, line: 949, type: !6)
!470 = !DILocation(line: 949, column: 22, scope: !468)
!471 = !DILocation(line: 950, column: 3, scope: !468)
!472 = !DILocation(line: 951, column: 3, scope: !468)
!473 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 954, type: !113, scopeLine: 954, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!474 = !DILocation(line: 955, column: 18, scope: !473)
!475 = !DILocation(line: 956, column: 1, scope: !473)
!476 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 958, type: !477, scopeLine: 958, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!477 = !DISubroutineType(types: !478)
!478 = !{!10}
!479 = !DILocation(line: 960, column: 20, scope: !476)
!480 = !DILocation(line: 993, column: 3, scope: !476)
