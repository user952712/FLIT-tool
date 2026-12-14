; ModuleID = 'module_2_i8xx_tco_1.ll'
source_filename = "i8xx_tco_1.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@heartbeat = dso_local global i32 30, align 4, !dbg !0
@nowayout = dso_local global i32 0, align 4, !dbg !6
@tco1_rld = dso_local global i8 0, align 1, !dbg !22
@tco_lock = dso_local global i32 0, align 4, !dbg !12
@tco_expect_close = dso_local global i8 0, align 1, !dbg !17
@.str = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.1 = private unnamed_addr constant [13 x i8] c"i8xx_tco_1.c\00", align 1
@__PRETTY_FUNCTION__.i8xx_tco_release = private unnamed_addr constant [24 x i8] c"void i8xx_tco_release()\00", align 1
@timer_alive = dso_local global i64 0, align 8, !dbg !14
@tco_write_buf = dso_local global i8 0, align 1, !dbg !20
@cnt3 = dso_local global i32 0, align 4, !dbg !44
@__PRETTY_FUNCTION__.isr1 = private unnamed_addr constant [12 x i8] c"void isr1()\00", align 1
@cnt2 = dso_local global i32 0, align 4, !dbg !42
@__PRETTY_FUNCTION__.isr2 = private unnamed_addr constant [12 x i8] c"void isr2()\00", align 1
@cnt1 = dso_local global i32 0, align 4, !dbg !40
@ACPIBASE = dso_local global i32 0, align 4, !dbg !9
@tco1_cnt_b0 = dso_local global i32 0, align 4, !dbg !24
@tco1_cnt_b1 = dso_local global i32 0, align 4, !dbg !26
@tco1_cnt_b2 = dso_local global i32 0, align 4, !dbg !28
@tco1_cnt_b3 = dso_local global i32 0, align 4, !dbg !30
@tco1_cnt_b4 = dso_local global i32 0, align 4, !dbg !32
@tco1_cnt_b5 = dso_local global i32 0, align 4, !dbg !34
@tco1_cnt_b6 = dso_local global i32 0, align 4, !dbg !36
@tco1_cnt_b7 = dso_local global i32 0, align 4, !dbg !38
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [3 x void ()*] [void ()* @isr1, void ()* @isr2, void ()* @task_main]
@__thread_functions__ = constant void ()** getelementptr inbounds ([3 x void ()*], [3 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 3
@__thread_priorities_internal_array = private constant [3 x i32] [i32 1, i32 2, i32 0]
@__thread_priorities__ = constant i32* getelementptr inbounds ([3 x i32], [3 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_lock(i32 %l) #0 !dbg !50 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !53, metadata !DIExpression()), !dbg !54
  br label %do.body, !dbg !55

do.body:                                          ; preds = %entry
  br label %while.cond, !dbg !56

while.cond:                                       ; preds = %while.body, %do.body
  %0 = load i32, i32* %l.addr, align 4, !dbg !58
  %tobool = icmp ne i32 %0, 0, !dbg !56
  br i1 %tobool, label %while.body, label %while.end, !dbg !56

while.body:                                       ; preds = %while.cond
  br label %while.cond, !dbg !56, !llvm.loop !59

while.end:                                        ; preds = %while.cond
  br label %do.end, !dbg !62

do.end:                                           ; preds = %while.end
  ret void, !dbg !63
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_unlock(i32 %l) #0 !dbg !64 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !65, metadata !DIExpression()), !dbg !66
  br label %do.body, !dbg !67

do.body:                                          ; preds = %entry
  store i32 0, i32* %l.addr, align 4, !dbg !68
  br label %do.end, !dbg !70

do.end:                                           ; preds = %do.body
  ret void, !dbg !71
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @outb(i32 %v, i32 %l) #0 !dbg !72 {
entry:
  %v.addr = alloca i32, align 4
  %l.addr = alloca i32, align 4
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !75, metadata !DIExpression()), !dbg !76
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !77, metadata !DIExpression()), !dbg !78
  br label %do.body, !dbg !79

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %v.addr, align 4, !dbg !80
  store i32 %0, i32* %l.addr, align 4, !dbg !82
  br label %do.end, !dbg !83

do.end:                                           ; preds = %do.body
  ret void, !dbg !84
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @clear_bit(i32 %unused, i32 %v) #0 !dbg !85 {
entry:
  %unused.addr = alloca i32, align 4
  %v.addr = alloca i32, align 4
  store i32 %unused, i32* %unused.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %unused.addr, metadata !86, metadata !DIExpression()), !dbg !87
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !88, metadata !DIExpression()), !dbg !89
  br label %do.body, !dbg !90

do.body:                                          ; preds = %entry
  store i32 0, i32* %v.addr, align 4, !dbg !91
  br label %do.end, !dbg !93

do.end:                                           ; preds = %do.body
  ret void, !dbg !94
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local zeroext i8 @seconds_to_ticks(i32 %seconds) #0 !dbg !95 {
entry:
  %seconds.addr = alloca i32, align 4
  store i32 %seconds, i32* %seconds.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %seconds.addr, metadata !99, metadata !DIExpression()), !dbg !100
  %0 = load i32, i32* %seconds.addr, align 4, !dbg !101
  %mul = mul nsw i32 %0, 10, !dbg !102
  %div = sdiv i32 %mul, 6, !dbg !103
  %conv = trunc i32 %div to i8, !dbg !104
  ret i8 %conv, !dbg !105
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @tco_timer_keepalive() #0 !dbg !106 {
entry:
  br label %do.body, !dbg !109

do.body:                                          ; preds = %entry
  %0 = load i8, i8* @tco1_rld, align 1, !dbg !110
  %conv = sext i8 %0 to i32, !dbg !110
  call void @outb(i32 1, i32 %conv), !dbg !112
  br label %do.end, !dbg !113

do.end:                                           ; preds = %do.body
  ret void, !dbg !114
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @tco_timer_set_heartbeat(i32 %t) #0 !dbg !115 {
entry:
  %retval = alloca i32, align 4
  %t.addr = alloca i32, align 4
  %val = alloca i8, align 1
  %tmrval = alloca i8, align 1
  store i32 %t, i32* %t.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %t.addr, metadata !118, metadata !DIExpression()), !dbg !119
  call void @llvm.dbg.declare(metadata i8* %val, metadata !120, metadata !DIExpression()), !dbg !121
  call void @llvm.dbg.declare(metadata i8* %tmrval, metadata !122, metadata !DIExpression()), !dbg !123
  %0 = load i32, i32* %t.addr, align 4, !dbg !124
  %call = call zeroext i8 @seconds_to_ticks(i32 %0), !dbg !125
  store i8 %call, i8* %tmrval, align 1, !dbg !126
  %1 = load i8, i8* %tmrval, align 1, !dbg !127
  %conv = zext i8 %1 to i32, !dbg !127
  %cmp = icmp sgt i32 %conv, 63, !dbg !129
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !130

lor.lhs.false:                                    ; preds = %entry
  %2 = load i8, i8* %tmrval, align 1, !dbg !131
  %conv2 = zext i8 %2 to i32, !dbg !131
  %cmp3 = icmp slt i32 %conv2, 4, !dbg !132
  br i1 %cmp3, label %if.then, label %if.end, !dbg !133

if.then:                                          ; preds = %lor.lhs.false, %entry
  store i32 -22, i32* %retval, align 4, !dbg !134
  br label %return, !dbg !134

if.end:                                           ; preds = %lor.lhs.false
  %3 = load i32, i32* @tco_lock, align 4, !dbg !135
  call void @spin_lock(i32 %3), !dbg !136
  store i8 0, i8* %val, align 1, !dbg !137
  %4 = load i8, i8* %val, align 1, !dbg !138
  %conv5 = zext i8 %4 to i32, !dbg !138
  %and = and i32 %conv5, 192, !dbg !138
  %conv6 = trunc i32 %and to i8, !dbg !138
  store i8 %conv6, i8* %val, align 1, !dbg !138
  %5 = load i8, i8* %tmrval, align 1, !dbg !139
  %conv7 = zext i8 %5 to i32, !dbg !139
  %6 = load i8, i8* %val, align 1, !dbg !140
  %conv8 = zext i8 %6 to i32, !dbg !140
  %or = or i32 %conv8, %conv7, !dbg !140
  %conv9 = trunc i32 %or to i8, !dbg !140
  store i8 %conv9, i8* %val, align 1, !dbg !140
  store i8 0, i8* %val, align 1, !dbg !141
  %7 = load i32, i32* @tco_lock, align 4, !dbg !142
  call void @spin_unlock(i32 %7), !dbg !143
  %8 = load i8, i8* %val, align 1, !dbg !144
  %conv10 = zext i8 %8 to i32, !dbg !144
  %and11 = and i32 %conv10, 63, !dbg !146
  %9 = load i8, i8* %tmrval, align 1, !dbg !147
  %conv12 = zext i8 %9 to i32, !dbg !147
  %cmp13 = icmp ne i32 %and11, %conv12, !dbg !148
  br i1 %cmp13, label %if.then15, label %if.end16, !dbg !149

if.then15:                                        ; preds = %if.end
  store i32 -22, i32* %retval, align 4, !dbg !150
  br label %return, !dbg !150

if.end16:                                         ; preds = %if.end
  %10 = load i32, i32* %t.addr, align 4, !dbg !151
  store i32 %10, i32* @heartbeat, align 4, !dbg !152
  store i32 0, i32* %retval, align 4, !dbg !153
  br label %return, !dbg !153

return:                                           ; preds = %if.end16, %if.then15, %if.then
  %11 = load i32, i32* %retval, align 4, !dbg !154
  ret i32 %11, !dbg !154
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @i8xx_tco_release(i32 %0) #0 !dbg !155 {
entry:
  %.addr = alloca i32, align 4
  store i32 %0, i32* %.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %.addr, metadata !156, metadata !DIExpression()), !dbg !157
  br label %do.body, !dbg !158

do.body:                                          ; preds = %entry
  %1 = load i8, i8* @tco_expect_close, align 1, !dbg !159
  %conv = sext i8 %1 to i32, !dbg !159
  %cmp = icmp ne i32 %conv, 42, !dbg !162
  br i1 %cmp, label %if.then, label %if.else, !dbg !163

if.then:                                          ; preds = %do.body
  call void @__assert_fail(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0), i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.1, i64 0, i64 0), i32 372, i8* getelementptr inbounds ([24 x i8], [24 x i8]* @__PRETTY_FUNCTION__.i8xx_tco_release, i64 0, i64 0)) #5, !dbg !164
  unreachable, !dbg !164

if.else:                                          ; preds = %do.body
  br label %if.end

if.end:                                           ; preds = %if.else
  %2 = load i64, i64* @timer_alive, align 8, !dbg !168
  %conv2 = trunc i64 %2 to i32, !dbg !168
  call void @clear_bit(i32 0, i32 %conv2), !dbg !169
  store i8 0, i8* @tco_expect_close, align 1, !dbg !170
  br label %do.end, !dbg !171

do.end:                                           ; preds = %if.end
  ret void, !dbg !172
}

; Function Attrs: noreturn nounwind
declare dso_local void @__assert_fail(i8*, i8*, i32, i8*) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @i8xx_tco_write(i32 %len) #0 !dbg !173 {
entry:
  %len.addr = alloca i32, align 4
  store i32 %len, i32* %len.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %len.addr, metadata !174, metadata !DIExpression()), !dbg !175
  br label %do.body, !dbg !176

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %len.addr, align 4, !dbg !177
  %tobool = icmp ne i32 %0, 0, !dbg !177
  br i1 %tobool, label %if.then, label %if.end6, !dbg !180

if.then:                                          ; preds = %do.body
  %1 = load i32, i32* @nowayout, align 4, !dbg !181
  %tobool1 = icmp ne i32 %1, 0, !dbg !181
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !184

if.then2:                                         ; preds = %if.then
  store i8 0, i8* @tco_expect_close, align 1, !dbg !185
  %2 = load i8, i8* @tco_write_buf, align 1, !dbg !187
  %conv = sext i8 %2 to i32, !dbg !187
  %cmp = icmp eq i32 %conv, 86, !dbg !189
  br i1 %cmp, label %if.then4, label %if.end, !dbg !190

if.then4:                                         ; preds = %if.then2
  store i8 42, i8* @tco_expect_close, align 1, !dbg !191
  br label %if.end, !dbg !193

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !194

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !195

if.end6:                                          ; preds = %if.end5, %do.body
  call void @tco_timer_keepalive(), !dbg !196
  br label %do.end, !dbg !197

do.end:                                           ; preds = %if.end6
  ret void, !dbg !198
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @task_main() #0 !dbg !199 {
entry:
  call void @_sym_notify_basic_block(i64 102062672)
  %v.addr.i = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 0, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !200
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !200
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !200
  call void @__schedule__(i32 11, i32 420, i32 2, i32 0, i8* %4, i32 4), !dbg !200
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !200
  %6 = icmp eq i8* null, %3, !dbg !200
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !200

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !200
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !200
  br label %entry.split.split, !dbg !200

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !200
  %tobool.i = icmp ne i32 %5, 0, !dbg !200
  %10 = icmp eq i8* null, %9, !dbg !202
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !202

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 102196464, i32 0, i32 2, i32 420), !dbg !202
  br label %entry.split.split.split.split, !dbg !202

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !202

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 102196864), !dbg !203
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !203
  call void @__schedule__(i32 12, i32 421, i32 2, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !203
  %12 = load i32, i32* @nowayout, align 4, !dbg !203
  %13 = icmp eq i8* null, %11, !dbg !203
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !203

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !203
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !203
  br label %if.then.i.split.split, !dbg !203

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !203
  %tobool1.i = icmp ne i32 %12, 0, !dbg !203
  %17 = icmp eq i8* null, %16, !dbg !204
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !204

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 102197392, i32 1, i32 2, i32 421), !dbg !204
  br label %if.then.i.split.split.split.split, !dbg !204

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !204

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 102197472), !dbg !205
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !205
  call void @__schedule__(i32 13, i32 424, i32 2, i32 1, i8* @tco_expect_close, i32 1), !dbg !205
  store i8 0, i8* @tco_expect_close, align 1, !dbg !205
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !206
  call void @__schedule__(i32 14, i32 426, i32 2, i32 0, i8* @tco_write_buf, i32 1), !dbg !206
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !206
  %20 = icmp eq i8* null, %18, !dbg !206
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !206

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !206
  br label %if.then2.i.split.split, !dbg !206

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !206
  %conv.i = sext i8 %19 to i32, !dbg !206
  %23 = icmp eq i8* null, %22, !dbg !207
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !207

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !207
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !207
  br label %if.then2.i.split.split.split.split, !dbg !207

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !207
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !207
  %27 = icmp eq i8* null, %26, !dbg !208
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !208

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 102198240, i32 2, i32 2, i32 426), !dbg !208
  br label %if.then2.i.split.split.split.split.split.split, !dbg !208

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !208

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 102198832), !dbg !209
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !209
  call void @__schedule__(i32 15, i32 427, i32 2, i32 1, i8* @tco_expect_close, i32 1), !dbg !209
  store i8 42, i8* @tco_expect_close, align 1, !dbg !209
  br label %if.end.i, !dbg !210

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 102198352), !dbg !211
  br label %if.end5.i, !dbg !211

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 102198592), !dbg !212
  br label %i8xx_tco_write.exit, !dbg !212

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 102172560), !dbg !213
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !213
  call void @__schedule__(i32 16, i32 276, i32 2, i32 0, i8* @tco1_rld, i32 1), !dbg !213
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !213
  %30 = icmp eq i8* null, %28, !dbg !213
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !213

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !213
  br label %i8xx_tco_write.exit.split.split, !dbg !213

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !213
  %conv.i1 = sext i8 %29 to i32, !dbg !213
  %33 = bitcast i32* %v.addr.i to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i1, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i to i64, !dbg !215
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !215
  %39 = bitcast i32* %v.addr.i to i8*, !dbg !215
  call void @__schedule__(i32 17, i32 152, i32 2, i32 0, i8* %39, i32 4), !dbg !215
  %40 = load i32, i32* %v.addr.i, align 4, !dbg !215
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !217
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !217
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !217
  call void @__schedule__(i32 18, i32 152, i32 2, i32 1, i8* %42, i32 4), !dbg !217
  store i32 %40, i32* %l.addr.i, align 4, !dbg !217
  %43 = bitcast i32* %v.addr.i to i8*, !dbg !218
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !218
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !219
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !220
  call void @__schedule__(i32 19, i32 744, i32 2, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !220
  %47 = load i32, i32* @cnt3, align 4, !dbg !220
  %48 = icmp eq i8* null, %46, !dbg !220
  br i1 %48, label %i8xx_tco_write.exit.split.split.split.split, label %i8xx_tco_write.exit.split.split.split, !dbg !220

i8xx_tco_write.exit.split.split.split:            ; preds = %i8xx_tco_write.exit.split.split
  %49 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !220
  %50 = call i8* @_sym_build_add(i8* %46, i8* %49), !dbg !220
  br label %i8xx_tco_write.exit.split.split.split.split, !dbg !220

i8xx_tco_write.exit.split.split.split.split:      ; preds = %i8xx_tco_write.exit.split.split.split, %i8xx_tco_write.exit.split.split
  %51 = phi i8* [ null, %i8xx_tco_write.exit.split.split ], [ %50, %i8xx_tco_write.exit.split.split.split ], !dbg !220
  %inc = add nsw i32 %47, 1, !dbg !220
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %51, i1 true), !dbg !220
  call void @__schedule__(i32 20, i32 744, i32 2, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !220
  store i32 %inc, i32* @cnt3, align 4, !dbg !220
  call void @__schedule__(i32 -1, i32 747, i32 2, i32 3, i8* null, i32 -1), !dbg !221
  ret void, !dbg !221
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr1() #0 !dbg !222 {
entry:
  call void @_sym_notify_basic_block(i64 102074496)
  %v.addr.i2 = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %unused.addr.i = alloca i32, align 4
  %v.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i8* null, i1 true), !dbg !223
  call void @__schedule__(i32 21, i32 754, i32 0, i32 1, i8* @tco_write_buf, i32 1), !dbg !223
  store i8 86, i8* @tco_write_buf, align 1, !dbg !223
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 1, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !224
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !224
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !224
  call void @__schedule__(i32 22, i32 420, i32 0, i32 0, i8* %4, i32 4), !dbg !224
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !224
  %6 = icmp eq i8* null, %3, !dbg !224
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !224

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !224
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !224
  br label %entry.split.split, !dbg !224

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !224
  %tobool.i = icmp ne i32 %5, 0, !dbg !224
  %10 = icmp eq i8* null, %9, !dbg !226
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !226

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 102173088, i32 3, i32 0, i32 420), !dbg !226
  br label %entry.split.split.split.split, !dbg !226

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !226

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 102172640), !dbg !227
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !227
  call void @__schedule__(i32 23, i32 421, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !227
  %12 = load i32, i32* @nowayout, align 4, !dbg !227
  %13 = icmp eq i8* null, %11, !dbg !227
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !227

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !227
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !227
  br label %if.then.i.split.split, !dbg !227

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !227
  %tobool1.i = icmp ne i32 %12, 0, !dbg !227
  %17 = icmp eq i8* null, %16, !dbg !228
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !228

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 102175600, i32 4, i32 0, i32 421), !dbg !228
  br label %if.then.i.split.split.split.split, !dbg !228

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !228

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 102188128), !dbg !229
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !229
  call void @__schedule__(i32 24, i32 424, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !229
  store i8 0, i8* @tco_expect_close, align 1, !dbg !229
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !230
  call void @__schedule__(i32 25, i32 426, i32 0, i32 0, i8* @tco_write_buf, i32 1), !dbg !230
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !230
  %20 = icmp eq i8* null, %18, !dbg !230
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !230

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !230
  br label %if.then2.i.split.split, !dbg !230

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !230
  %conv.i = sext i8 %19 to i32, !dbg !230
  %23 = icmp eq i8* null, %22, !dbg !231
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !231

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !231
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !231
  br label %if.then2.i.split.split.split.split, !dbg !231

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !231
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !231
  %27 = icmp eq i8* null, %26, !dbg !232
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !232

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 102175904, i32 5, i32 0, i32 426), !dbg !232
  br label %if.then2.i.split.split.split.split.split.split, !dbg !232

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !232

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 102189152), !dbg !233
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !233
  call void @__schedule__(i32 26, i32 427, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !233
  store i8 42, i8* @tco_expect_close, align 1, !dbg !233
  br label %if.end.i, !dbg !234

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 102188720), !dbg !235
  br label %if.end5.i, !dbg !235

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 102188912), !dbg !236
  br label %i8xx_tco_write.exit, !dbg !236

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 102177648), !dbg !237
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !237
  call void @__schedule__(i32 27, i32 276, i32 0, i32 0, i8* @tco1_rld, i32 1), !dbg !237
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !237
  %30 = icmp eq i8* null, %28, !dbg !237
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !237

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !237
  br label %i8xx_tco_write.exit.split.split, !dbg !237

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !237
  %conv.i1 = sext i8 %29 to i32, !dbg !237
  %33 = bitcast i32* %v.addr.i2 to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i2 to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i2, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i1, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i2 to i64, !dbg !239
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !239
  %39 = bitcast i32* %v.addr.i2 to i8*, !dbg !239
  call void @__schedule__(i32 28, i32 152, i32 0, i32 0, i8* %39, i32 4), !dbg !239
  %40 = load i32, i32* %v.addr.i2, align 4, !dbg !239
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !241
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !241
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !241
  call void @__schedule__(i32 29, i32 152, i32 0, i32 1, i8* %42, i32 4), !dbg !241
  store i32 %40, i32* %l.addr.i, align 4, !dbg !241
  %43 = bitcast i32* %v.addr.i2 to i8*, !dbg !242
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !242
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !243
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !244
  call void @__schedule__(i32 30, i32 756, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !244
  store i8 42, i8* @tco_expect_close, align 1, !dbg !244
  br label %do.body, !dbg !245

do.body:                                          ; preds = %i8xx_tco_write.exit.split.split
  call void @_sym_notify_basic_block(i64 102074944), !dbg !246
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i1 true), !dbg !246
  call void @__schedule__(i32 31, i32 762, i32 0, i32 0, i8* @tco_expect_close, i32 1), !dbg !246
  %47 = load i8, i8* @tco_expect_close, align 1, !dbg !246
  %48 = icmp eq i8* null, %46, !dbg !246
  br i1 %48, label %do.body.split.split, label %do.body.split, !dbg !246

do.body.split:                                    ; preds = %do.body
  %49 = call i8* @_sym_build_sext(i8* %46, i8 24), !dbg !246
  br label %do.body.split.split, !dbg !246

do.body.split.split:                              ; preds = %do.body.split, %do.body
  %50 = phi i8* [ null, %do.body ], [ %49, %do.body.split ], !dbg !246
  %conv = sext i8 %47 to i32, !dbg !246
  %51 = icmp eq i8* null, %50, !dbg !249
  br i1 %51, label %do.body.split.split.split.split, label %do.body.split.split.split, !dbg !249

do.body.split.split.split:                        ; preds = %do.body.split.split
  %52 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !249
  %53 = call i8* @_sym_build_not_equal(i8* %50, i8* %52), !dbg !249
  br label %do.body.split.split.split.split, !dbg !249

do.body.split.split.split.split:                  ; preds = %do.body.split.split.split, %do.body.split.split
  %54 = phi i8* [ null, %do.body.split.split ], [ %53, %do.body.split.split.split ], !dbg !249
  %cmp = icmp ne i32 %conv, 42, !dbg !249
  %55 = icmp eq i8* null, %54, !dbg !250
  br i1 %55, label %do.body.split.split.split.split.split.split, label %do.body.split.split.split.split.split, !dbg !250

do.body.split.split.split.split.split:            ; preds = %do.body.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %54, i1 %cmp, i64 102077376, i32 6, i32 0, i32 762), !dbg !250
  br label %do.body.split.split.split.split.split.split, !dbg !250

do.body.split.split.split.split.split.split:      ; preds = %do.body.split.split.split.split.split, %do.body.split.split.split.split
  br i1 %cmp, label %if.then, label %if.else, !dbg !250

if.then:                                          ; preds = %do.body.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 102075024), !dbg !251
  call void @_sym_notify_call(i64 102077664), !dbg !251
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !251
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !251
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !251
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !251
  call void @__dd4av_assert_fail__(i32 763, i32 0), !dbg !251
  call void @_sym_notify_ret(i64 102077664), !dbg !251
  unreachable, !dbg !251

if.else:                                          ; preds = %do.body.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 102075104)
  br label %if.end

if.end:                                           ; preds = %if.else
  call void @_sym_notify_basic_block(i64 102075184), !dbg !255
  %56 = call i8* @_sym_read_memory(i64 ptrtoint (i64* @timer_alive to i64), i64 8, i1 true), !dbg !255
  call void @__schedule__(i32 32, i32 768, i32 0, i32 0, i8* bitcast (i64* @timer_alive to i8*), i32 8), !dbg !255
  %57 = load i64, i64* @timer_alive, align 8, !dbg !255
  %58 = icmp eq i8* null, %56, !dbg !255
  br i1 %58, label %if.end.split.split, label %if.end.split, !dbg !255

if.end.split:                                     ; preds = %if.end
  %59 = call i8* @_sym_build_trunc(i8* %56, i8 32), !dbg !255
  br label %if.end.split.split, !dbg !255

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %60 = phi i8* [ null, %if.end ], [ %59, %if.end.split ], !dbg !255
  %conv2 = trunc i64 %57 to i32, !dbg !255
  %61 = bitcast i32* %unused.addr.i to i8*
  %62 = bitcast i32* %v.addr.i to i8*
  %63 = ptrtoint i32* %unused.addr.i to i64
  call void @_sym_write_memory(i64 %63, i64 4, i8* null, i1 true)
  store i32 0, i32* %unused.addr.i, align 4
  %64 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %64, i64 4, i8* %60, i1 true)
  store i32 %conv2, i32* %v.addr.i, align 4
  %65 = ptrtoint i32* %v.addr.i to i64, !dbg !256
  call void @_sym_write_memory(i64 %65, i64 4, i8* null, i1 true), !dbg !256
  %66 = bitcast i32* %v.addr.i to i8*, !dbg !256
  call void @__schedule__(i32 33, i32 162, i32 0, i32 1, i8* %66, i32 4), !dbg !256
  store i32 0, i32* %v.addr.i, align 4, !dbg !256
  %67 = bitcast i32* %unused.addr.i to i8*, !dbg !258
  %68 = bitcast i32* %v.addr.i to i8*, !dbg !258
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !259
  call void @__schedule__(i32 34, i32 769, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !259
  store i8 0, i8* @tco_expect_close, align 1, !dbg !259
  br label %do.end, !dbg !260

do.end:                                           ; preds = %if.end.split.split
  call void @_sym_notify_basic_block(i64 102075264), !dbg !261
  %69 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !261
  call void @__schedule__(i32 35, i32 771, i32 0, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !261
  %70 = load i32, i32* @cnt2, align 4, !dbg !261
  %71 = icmp eq i8* null, %69, !dbg !261
  br i1 %71, label %do.end.split.split, label %do.end.split, !dbg !261

do.end.split:                                     ; preds = %do.end
  %72 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !261
  %73 = call i8* @_sym_build_add(i8* %69, i8* %72), !dbg !261
  br label %do.end.split.split, !dbg !261

do.end.split.split:                               ; preds = %do.end.split, %do.end
  %74 = phi i8* [ null, %do.end ], [ %73, %do.end.split ], !dbg !261
  %inc = add nsw i32 %70, 1, !dbg !261
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %74, i1 true), !dbg !261
  call void @__schedule__(i32 36, i32 771, i32 0, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !261
  store i32 %inc, i32* @cnt2, align 4, !dbg !261
  call void @__schedule__(i32 -1, i32 774, i32 0, i32 3, i8* null, i32 -1), !dbg !262
  ret void, !dbg !262
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @isr2() #0 !dbg !263 {
entry:
  call void @_sym_notify_basic_block(i64 101998640)
  %v.addr.i2 = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %unused.addr.i = alloca i32, align 4
  %v.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i8* null, i1 true), !dbg !264
  call void @__schedule__(i32 37, i32 782, i32 1, i32 1, i8* @tco_write_buf, i32 1), !dbg !264
  store i8 86, i8* @tco_write_buf, align 1, !dbg !264
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 1, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !265
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !265
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !265
  call void @__schedule__(i32 38, i32 420, i32 1, i32 0, i8* %4, i32 4), !dbg !265
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !265
  %6 = icmp eq i8* null, %3, !dbg !265
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !265

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !265
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !265
  br label %entry.split.split, !dbg !265

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !265
  %tobool.i = icmp ne i32 %5, 0, !dbg !265
  %10 = icmp eq i8* null, %9, !dbg !267
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !267

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 102201136, i32 7, i32 1, i32 420), !dbg !267
  br label %entry.split.split.split.split, !dbg !267

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !267

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 102201504), !dbg !268
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !268
  call void @__schedule__(i32 39, i32 421, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !268
  %12 = load i32, i32* @nowayout, align 4, !dbg !268
  %13 = icmp eq i8* null, %11, !dbg !268
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !268

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !268
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !268
  br label %if.then.i.split.split, !dbg !268

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !268
  %tobool1.i = icmp ne i32 %12, 0, !dbg !268
  %17 = icmp eq i8* null, %16, !dbg !269
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !269

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 102202032, i32 8, i32 1, i32 421), !dbg !269
  br label %if.then.i.split.split.split.split, !dbg !269

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !269

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 102202112), !dbg !270
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !270
  call void @__schedule__(i32 40, i32 424, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !270
  store i8 0, i8* @tco_expect_close, align 1, !dbg !270
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !271
  call void @__schedule__(i32 41, i32 426, i32 1, i32 0, i8* @tco_write_buf, i32 1), !dbg !271
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !271
  %20 = icmp eq i8* null, %18, !dbg !271
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !271

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !271
  br label %if.then2.i.split.split, !dbg !271

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !271
  %conv.i = sext i8 %19 to i32, !dbg !271
  %23 = icmp eq i8* null, %22, !dbg !272
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !272

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !272
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !272
  br label %if.then2.i.split.split.split.split, !dbg !272

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !272
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !272
  %27 = icmp eq i8* null, %26, !dbg !273
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !273

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 102202880, i32 9, i32 1, i32 426), !dbg !273
  br label %if.then2.i.split.split.split.split.split.split, !dbg !273

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !273

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 102203472), !dbg !274
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !274
  call void @__schedule__(i32 42, i32 427, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !274
  store i8 42, i8* @tco_expect_close, align 1, !dbg !274
  br label %if.end.i, !dbg !275

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 102202992), !dbg !276
  br label %if.end5.i, !dbg !276

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 102203232), !dbg !277
  br label %i8xx_tco_write.exit, !dbg !277

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 102078912), !dbg !278
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !278
  call void @__schedule__(i32 43, i32 276, i32 1, i32 0, i8* @tco1_rld, i32 1), !dbg !278
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !278
  %30 = icmp eq i8* null, %28, !dbg !278
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !278

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !278
  br label %i8xx_tco_write.exit.split.split, !dbg !278

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !278
  %conv.i1 = sext i8 %29 to i32, !dbg !278
  %33 = bitcast i32* %v.addr.i2 to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i2 to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i2, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i1, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i2 to i64, !dbg !280
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !280
  %39 = bitcast i32* %v.addr.i2 to i8*, !dbg !280
  call void @__schedule__(i32 44, i32 152, i32 1, i32 0, i8* %39, i32 4), !dbg !280
  %40 = load i32, i32* %v.addr.i2, align 4, !dbg !280
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !282
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !282
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !282
  call void @__schedule__(i32 45, i32 152, i32 1, i32 1, i8* %42, i32 4), !dbg !282
  store i32 %40, i32* %l.addr.i, align 4, !dbg !282
  %43 = bitcast i32* %v.addr.i2 to i8*, !dbg !283
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !283
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !284
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !285
  call void @__schedule__(i32 46, i32 784, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !285
  store i8 42, i8* @tco_expect_close, align 1, !dbg !285
  br label %do.body, !dbg !286

do.body:                                          ; preds = %i8xx_tco_write.exit.split.split
  call void @_sym_notify_basic_block(i64 101999280), !dbg !287
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i1 true), !dbg !287
  call void @__schedule__(i32 47, i32 790, i32 1, i32 0, i8* @tco_expect_close, i32 1), !dbg !287
  %47 = load i8, i8* @tco_expect_close, align 1, !dbg !287
  %48 = icmp eq i8* null, %46, !dbg !287
  br i1 %48, label %do.body.split.split, label %do.body.split, !dbg !287

do.body.split:                                    ; preds = %do.body
  %49 = call i8* @_sym_build_sext(i8* %46, i8 24), !dbg !287
  br label %do.body.split.split, !dbg !287

do.body.split.split:                              ; preds = %do.body.split, %do.body
  %50 = phi i8* [ null, %do.body ], [ %49, %do.body.split ], !dbg !287
  %conv = sext i8 %47 to i32, !dbg !287
  %51 = icmp eq i8* null, %50, !dbg !290
  br i1 %51, label %do.body.split.split.split.split, label %do.body.split.split.split, !dbg !290

do.body.split.split.split:                        ; preds = %do.body.split.split
  %52 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !290
  %53 = call i8* @_sym_build_not_equal(i8* %50, i8* %52), !dbg !290
  br label %do.body.split.split.split.split, !dbg !290

do.body.split.split.split.split:                  ; preds = %do.body.split.split.split, %do.body.split.split
  %54 = phi i8* [ null, %do.body.split.split ], [ %53, %do.body.split.split.split ], !dbg !290
  %cmp = icmp ne i32 %conv, 42, !dbg !290
  %55 = icmp eq i8* null, %54, !dbg !291
  br i1 %55, label %do.body.split.split.split.split.split.split, label %do.body.split.split.split.split.split, !dbg !291

do.body.split.split.split.split.split:            ; preds = %do.body.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %54, i1 %cmp, i64 102082432, i32 10, i32 1, i32 790), !dbg !291
  br label %do.body.split.split.split.split.split.split, !dbg !291

do.body.split.split.split.split.split.split:      ; preds = %do.body.split.split.split.split.split, %do.body.split.split.split.split
  br i1 %cmp, label %if.then, label %if.else, !dbg !291

if.then:                                          ; preds = %do.body.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 102080096), !dbg !292
  call void @_sym_notify_call(i64 102082720), !dbg !292
  call void @_sym_set_parameter_expression(i8 0, i8* null), !dbg !292
  call void @_sym_set_parameter_expression(i8 1, i8* null), !dbg !292
  call void @_sym_set_parameter_expression(i8 2, i8* null), !dbg !292
  call void @_sym_set_parameter_expression(i8 3, i8* null), !dbg !292
  call void @__dd4av_assert_fail__(i32 791, i32 1), !dbg !292
  call void @_sym_notify_ret(i64 102082720), !dbg !292
  unreachable, !dbg !292

if.else:                                          ; preds = %do.body.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 102080176)
  br label %if.end

if.end:                                           ; preds = %if.else
  call void @_sym_notify_basic_block(i64 102080256), !dbg !296
  %56 = call i8* @_sym_read_memory(i64 ptrtoint (i64* @timer_alive to i64), i64 8, i1 true), !dbg !296
  call void @__schedule__(i32 48, i32 796, i32 1, i32 0, i8* bitcast (i64* @timer_alive to i8*), i32 8), !dbg !296
  %57 = load i64, i64* @timer_alive, align 8, !dbg !296
  %58 = icmp eq i8* null, %56, !dbg !296
  br i1 %58, label %if.end.split.split, label %if.end.split, !dbg !296

if.end.split:                                     ; preds = %if.end
  %59 = call i8* @_sym_build_trunc(i8* %56, i8 32), !dbg !296
  br label %if.end.split.split, !dbg !296

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %60 = phi i8* [ null, %if.end ], [ %59, %if.end.split ], !dbg !296
  %conv2 = trunc i64 %57 to i32, !dbg !296
  %61 = bitcast i32* %unused.addr.i to i8*
  %62 = bitcast i32* %v.addr.i to i8*
  %63 = ptrtoint i32* %unused.addr.i to i64
  call void @_sym_write_memory(i64 %63, i64 4, i8* null, i1 true)
  store i32 0, i32* %unused.addr.i, align 4
  %64 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %64, i64 4, i8* %60, i1 true)
  store i32 %conv2, i32* %v.addr.i, align 4
  %65 = ptrtoint i32* %v.addr.i to i64, !dbg !297
  call void @_sym_write_memory(i64 %65, i64 4, i8* null, i1 true), !dbg !297
  %66 = bitcast i32* %v.addr.i to i8*, !dbg !297
  call void @__schedule__(i32 49, i32 162, i32 1, i32 1, i8* %66, i32 4), !dbg !297
  store i32 0, i32* %v.addr.i, align 4, !dbg !297
  %67 = bitcast i32* %unused.addr.i to i8*, !dbg !299
  %68 = bitcast i32* %v.addr.i to i8*, !dbg !299
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !300
  call void @__schedule__(i32 50, i32 797, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !300
  store i8 0, i8* @tco_expect_close, align 1, !dbg !300
  br label %do.end, !dbg !301

do.end:                                           ; preds = %if.end.split.split
  call void @_sym_notify_basic_block(i64 102080336), !dbg !302
  %69 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !302
  call void @__schedule__(i32 51, i32 799, i32 1, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !302
  %70 = load i32, i32* @cnt1, align 4, !dbg !302
  %71 = icmp eq i8* null, %69, !dbg !302
  br i1 %71, label %do.end.split.split, label %do.end.split, !dbg !302

do.end.split:                                     ; preds = %do.end
  %72 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !302
  %73 = call i8* @_sym_build_add(i8* %69, i8* %72), !dbg !302
  br label %do.end.split.split, !dbg !302

do.end.split.split:                               ; preds = %do.end.split, %do.end
  %74 = phi i8* [ null, %do.end ], [ %73, %do.end.split ], !dbg !302
  %inc = add nsw i32 %70, 1, !dbg !302
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %74, i1 true), !dbg !302
  call void @__schedule__(i32 52, i32 799, i32 1, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !302
  store i32 %inc, i32* @cnt1, align 4, !dbg !302
  call void @__schedule__(i32 -1, i32 801, i32 1, i32 3, i8* null, i32 -1), !dbg !303
  ret void, !dbg !303
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !304 {
entry:
  call void @_sym_notify_basic_block(i64 102084416), !dbg !305
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !305
  store i8 0, i8* @tco_expect_close, align 1, !dbg !305
  ret void, !dbg !306
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !307 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i8 0, i8* @tco_expect_close, align 1, !dbg !310
  ret i32 0, !dbg !311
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
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @ACPIBASE, align 4
  store i32 0, i32* @tco1_cnt_b0, align 4
  store i32 0, i32* @tco1_cnt_b1, align 4
  store i32 0, i32* @tco1_cnt_b2, align 4
  store i32 0, i32* @tco1_cnt_b3, align 4
  store i32 0, i32* @tco1_cnt_b4, align 4
  store i32 0, i32* @tco1_cnt_b5, align 4
  store i32 0, i32* @tco1_cnt_b6, align 4
  store i32 0, i32* @tco1_cnt_b7, align 4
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
!llvm.module.flags = !{!46, !47, !48}
!llvm.ident = !{!49}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "heartbeat", scope: !2, file: !3, line: 177, type: !8, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "i8xx_tco_1.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AS_NI/i8xx_tco_1")
!4 = !{}
!5 = !{!0, !6, !9, !12, !14, !17, !20, !22, !24, !26, !28, !30, !32, !34, !36, !38, !40, !42, !44}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression())
!7 = distinct !DIGlobalVariable(name: "nowayout", scope: !2, file: !3, line: 185, type: !8, isLocal: false, isDefinition: true)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "ACPIBASE", scope: !2, file: !3, line: 109, type: !11, isLocal: false, isDefinition: true)
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(name: "tco_lock", scope: !2, file: !3, line: 112, type: !8, isLocal: false, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(name: "timer_alive", scope: !2, file: !3, line: 113, type: !16, isLocal: false, isDefinition: true)
!16 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "tco_expect_close", scope: !2, file: !3, line: 114, type: !19, isLocal: false, isDefinition: true)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(name: "tco_write_buf", scope: !2, file: !3, line: 119, type: !19, isLocal: false, isDefinition: true)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(name: "tco1_rld", scope: !2, file: !3, line: 122, type: !19, isLocal: false, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "tco1_cnt_b0", scope: !2, file: !3, line: 166, type: !8, isLocal: false, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(name: "tco1_cnt_b1", scope: !2, file: !3, line: 167, type: !8, isLocal: false, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(name: "tco1_cnt_b2", scope: !2, file: !3, line: 168, type: !8, isLocal: false, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(name: "tco1_cnt_b3", scope: !2, file: !3, line: 169, type: !8, isLocal: false, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(name: "tco1_cnt_b4", scope: !2, file: !3, line: 170, type: !8, isLocal: false, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "tco1_cnt_b5", scope: !2, file: !3, line: 171, type: !8, isLocal: false, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "tco1_cnt_b6", scope: !2, file: !3, line: 172, type: !8, isLocal: false, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "tco1_cnt_b7", scope: !2, file: !3, line: 173, type: !8, isLocal: false, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 729, type: !8, isLocal: false, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 729, type: !8, isLocal: false, isDefinition: true)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 729, type: !8, isLocal: false, isDefinition: true)
!46 = !{i32 7, !"Dwarf Version", i32 4}
!47 = !{i32 2, !"Debug Info Version", i32 3}
!48 = !{i32 1, !"wchar_size", i32 4}
!49 = !{!"clang version 12.0.1"}
!50 = distinct !DISubprogram(name: "spin_lock", scope: !3, file: !3, line: 136, type: !51, scopeLine: 136, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!51 = !DISubroutineType(types: !52)
!52 = !{null, !8}
!53 = !DILocalVariable(name: "l", arg: 1, scope: !50, file: !3, line: 136, type: !8)
!54 = !DILocation(line: 136, column: 20, scope: !50)
!55 = !DILocation(line: 137, column: 2, scope: !50)
!56 = !DILocation(line: 138, column: 3, scope: !57)
!57 = distinct !DILexicalBlock(scope: !50, file: !3, line: 137, column: 5)
!58 = !DILocation(line: 138, column: 10, scope: !57)
!59 = distinct !{!59, !56, !60, !61}
!60 = !DILocation(line: 138, column: 28, scope: !57)
!61 = !{!"llvm.loop.mustprogress"}
!62 = !DILocation(line: 139, column: 2, scope: !57)
!63 = !DILocation(line: 140, column: 1, scope: !50)
!64 = distinct !DISubprogram(name: "spin_unlock", scope: !3, file: !3, line: 143, type: !51, scopeLine: 143, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!65 = !DILocalVariable(name: "l", arg: 1, scope: !64, file: !3, line: 143, type: !8)
!66 = !DILocation(line: 143, column: 22, scope: !64)
!67 = !DILocation(line: 144, column: 3, scope: !64)
!68 = !DILocation(line: 145, column: 7, scope: !69)
!69 = distinct !DILexicalBlock(scope: !64, file: !3, line: 144, column: 6)
!70 = !DILocation(line: 146, column: 3, scope: !69)
!71 = !DILocation(line: 147, column: 1, scope: !64)
!72 = distinct !DISubprogram(name: "outb", scope: !3, file: !3, line: 150, type: !73, scopeLine: 150, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!73 = !DISubroutineType(types: !74)
!74 = !{null, !8, !8}
!75 = !DILocalVariable(name: "v", arg: 1, scope: !72, file: !3, line: 150, type: !8)
!76 = !DILocation(line: 150, column: 15, scope: !72)
!77 = !DILocalVariable(name: "l", arg: 2, scope: !72, file: !3, line: 150, type: !8)
!78 = !DILocation(line: 150, column: 22, scope: !72)
!79 = !DILocation(line: 151, column: 3, scope: !72)
!80 = !DILocation(line: 152, column: 9, scope: !81)
!81 = distinct !DILexicalBlock(scope: !72, file: !3, line: 151, column: 6)
!82 = !DILocation(line: 152, column: 7, scope: !81)
!83 = !DILocation(line: 153, column: 3, scope: !81)
!84 = !DILocation(line: 154, column: 1, scope: !72)
!85 = distinct !DISubprogram(name: "clear_bit", scope: !3, file: !3, line: 160, type: !73, scopeLine: 160, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!86 = !DILocalVariable(name: "unused", arg: 1, scope: !85, file: !3, line: 160, type: !8)
!87 = !DILocation(line: 160, column: 20, scope: !85)
!88 = !DILocalVariable(name: "v", arg: 2, scope: !85, file: !3, line: 160, type: !8)
!89 = !DILocation(line: 160, column: 32, scope: !85)
!90 = !DILocation(line: 161, column: 3, scope: !85)
!91 = !DILocation(line: 162, column: 7, scope: !92)
!92 = distinct !DILexicalBlock(scope: !85, file: !3, line: 161, column: 6)
!93 = !DILocation(line: 163, column: 3, scope: !92)
!94 = !DILocation(line: 164, column: 1, scope: !85)
!95 = distinct !DISubprogram(name: "seconds_to_ticks", scope: !3, file: !3, line: 192, type: !96, scopeLine: 193, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!96 = !DISubroutineType(types: !97)
!97 = !{!98, !8}
!98 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!99 = !DILocalVariable(name: "seconds", arg: 1, scope: !95, file: !3, line: 192, type: !8)
!100 = !DILocation(line: 192, column: 36, scope: !95)
!101 = !DILocation(line: 196, column: 10, scope: !95)
!102 = !DILocation(line: 196, column: 18, scope: !95)
!103 = !DILocation(line: 196, column: 24, scope: !95)
!104 = !DILocation(line: 196, column: 9, scope: !95)
!105 = !DILocation(line: 196, column: 2, scope: !95)
!106 = distinct !DISubprogram(name: "tco_timer_keepalive", scope: !3, file: !3, line: 272, type: !107, scopeLine: 272, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!107 = !DISubroutineType(types: !108)
!108 = !{null}
!109 = !DILocation(line: 273, column: 3, scope: !106)
!110 = !DILocation(line: 276, column: 16, scope: !111)
!111 = distinct !DILexicalBlock(scope: !106, file: !3, line: 273, column: 6)
!112 = !DILocation(line: 276, column: 5, scope: !111)
!113 = !DILocation(line: 278, column: 3, scope: !111)
!114 = !DILocation(line: 279, column: 1, scope: !106)
!115 = distinct !DISubprogram(name: "tco_timer_set_heartbeat", scope: !3, file: !3, line: 281, type: !116, scopeLine: 282, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!116 = !DISubroutineType(types: !117)
!117 = !{!8, !8}
!118 = !DILocalVariable(name: "t", arg: 1, scope: !115, file: !3, line: 281, type: !8)
!119 = !DILocation(line: 281, column: 34, scope: !115)
!120 = !DILocalVariable(name: "val", scope: !115, file: !3, line: 283, type: !98)
!121 = !DILocation(line: 283, column: 16, scope: !115)
!122 = !DILocalVariable(name: "tmrval", scope: !115, file: !3, line: 284, type: !98)
!123 = !DILocation(line: 284, column: 16, scope: !115)
!124 = !DILocation(line: 286, column: 28, scope: !115)
!125 = !DILocation(line: 286, column: 11, scope: !115)
!126 = !DILocation(line: 286, column: 9, scope: !115)
!127 = !DILocation(line: 289, column: 6, scope: !128)
!128 = distinct !DILexicalBlock(scope: !115, file: !3, line: 289, column: 6)
!129 = !DILocation(line: 289, column: 13, scope: !128)
!130 = !DILocation(line: 289, column: 20, scope: !128)
!131 = !DILocation(line: 289, column: 23, scope: !128)
!132 = !DILocation(line: 289, column: 30, scope: !128)
!133 = !DILocation(line: 289, column: 6, scope: !115)
!134 = !DILocation(line: 290, column: 3, scope: !128)
!135 = !DILocation(line: 293, column: 12, scope: !115)
!136 = !DILocation(line: 293, column: 2, scope: !115)
!137 = !DILocation(line: 294, column: 6, scope: !115)
!138 = !DILocation(line: 295, column: 6, scope: !115)
!139 = !DILocation(line: 296, column: 9, scope: !115)
!140 = !DILocation(line: 296, column: 6, scope: !115)
!141 = !DILocation(line: 299, column: 6, scope: !115)
!142 = !DILocation(line: 300, column: 14, scope: !115)
!143 = !DILocation(line: 300, column: 2, scope: !115)
!144 = !DILocation(line: 302, column: 7, scope: !145)
!145 = distinct !DILexicalBlock(scope: !115, file: !3, line: 302, column: 6)
!146 = !DILocation(line: 302, column: 11, scope: !145)
!147 = !DILocation(line: 302, column: 22, scope: !145)
!148 = !DILocation(line: 302, column: 19, scope: !145)
!149 = !DILocation(line: 302, column: 6, scope: !115)
!150 = !DILocation(line: 303, column: 3, scope: !145)
!151 = !DILocation(line: 305, column: 14, scope: !115)
!152 = !DILocation(line: 305, column: 12, scope: !115)
!153 = !DILocation(line: 306, column: 2, scope: !115)
!154 = !DILocation(line: 307, column: 1, scope: !115)
!155 = distinct !DISubprogram(name: "i8xx_tco_release", scope: !3, file: !3, line: 366, type: !51, scopeLine: 366, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!156 = !DILocalVariable(arg: 1, scope: !155, type: !8, flags: DIFlagArtificial)
!157 = !DILocation(line: 0, scope: !155)
!158 = !DILocation(line: 367, column: 3, scope: !155)
!159 = !DILocation(line: 371, column: 9, scope: !160)
!160 = distinct !DILexicalBlock(scope: !161, file: !3, line: 371, column: 9)
!161 = distinct !DILexicalBlock(scope: !155, file: !3, line: 367, column: 6)
!162 = !DILocation(line: 371, column: 26, scope: !160)
!163 = !DILocation(line: 371, column: 9, scope: !161)
!164 = !DILocation(line: 372, column: 7, scope: !165)
!165 = distinct !DILexicalBlock(scope: !166, file: !3, line: 372, column: 7)
!166 = distinct !DILexicalBlock(scope: !167, file: !3, line: 372, column: 7)
!167 = distinct !DILexicalBlock(scope: !160, file: !3, line: 371, column: 33)
!168 = !DILocation(line: 377, column: 18, scope: !161)
!169 = !DILocation(line: 377, column: 5, scope: !161)
!170 = !DILocation(line: 378, column: 22, scope: !161)
!171 = !DILocation(line: 379, column: 3, scope: !161)
!172 = !DILocation(line: 380, column: 1, scope: !155)
!173 = distinct !DISubprogram(name: "i8xx_tco_write", scope: !3, file: !3, line: 418, type: !51, scopeLine: 418, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!174 = !DILocalVariable(name: "len", arg: 1, scope: !173, file: !3, line: 418, type: !8)
!175 = !DILocation(line: 418, column: 25, scope: !173)
!176 = !DILocation(line: 419, column: 3, scope: !173)
!177 = !DILocation(line: 420, column: 9, scope: !178)
!178 = distinct !DILexicalBlock(scope: !179, file: !3, line: 420, column: 9)
!179 = distinct !DILexicalBlock(scope: !173, file: !3, line: 419, column: 6)
!180 = !DILocation(line: 420, column: 9, scope: !179)
!181 = !DILocation(line: 421, column: 12, scope: !182)
!182 = distinct !DILexicalBlock(scope: !183, file: !3, line: 421, column: 11)
!183 = distinct !DILexicalBlock(scope: !178, file: !3, line: 420, column: 14)
!184 = !DILocation(line: 421, column: 11, scope: !183)
!185 = !DILocation(line: 424, column: 26, scope: !186)
!186 = distinct !DILexicalBlock(scope: !182, file: !3, line: 421, column: 22)
!187 = !DILocation(line: 426, column: 13, scope: !188)
!188 = distinct !DILexicalBlock(scope: !186, file: !3, line: 426, column: 13)
!189 = !DILocation(line: 426, column: 27, scope: !188)
!190 = !DILocation(line: 426, column: 13, scope: !186)
!191 = !DILocation(line: 427, column: 28, scope: !192)
!192 = distinct !DILexicalBlock(scope: !188, file: !3, line: 426, column: 35)
!193 = !DILocation(line: 428, column: 9, scope: !192)
!194 = !DILocation(line: 429, column: 7, scope: !186)
!195 = !DILocation(line: 430, column: 5, scope: !183)
!196 = !DILocation(line: 431, column: 6, scope: !179)
!197 = !DILocation(line: 432, column: 3, scope: !179)
!198 = !DILocation(line: 433, column: 1, scope: !173)
!199 = distinct !DISubprogram(name: "task_main", scope: !3, file: !3, line: 736, type: !107, scopeLine: 737, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!200 = !DILocation(line: 420, column: 9, scope: !178, inlinedAt: !201)
!201 = distinct !DILocation(line: 743, column: 9, scope: !199)
!202 = !DILocation(line: 420, column: 9, scope: !179, inlinedAt: !201)
!203 = !DILocation(line: 421, column: 12, scope: !182, inlinedAt: !201)
!204 = !DILocation(line: 421, column: 11, scope: !183, inlinedAt: !201)
!205 = !DILocation(line: 424, column: 26, scope: !186, inlinedAt: !201)
!206 = !DILocation(line: 426, column: 13, scope: !188, inlinedAt: !201)
!207 = !DILocation(line: 426, column: 27, scope: !188, inlinedAt: !201)
!208 = !DILocation(line: 426, column: 13, scope: !186, inlinedAt: !201)
!209 = !DILocation(line: 427, column: 28, scope: !192, inlinedAt: !201)
!210 = !DILocation(line: 428, column: 9, scope: !192, inlinedAt: !201)
!211 = !DILocation(line: 429, column: 7, scope: !186, inlinedAt: !201)
!212 = !DILocation(line: 430, column: 5, scope: !183, inlinedAt: !201)
!213 = !DILocation(line: 276, column: 16, scope: !111, inlinedAt: !214)
!214 = distinct !DILocation(line: 431, column: 6, scope: !179, inlinedAt: !201)
!215 = !DILocation(line: 152, column: 9, scope: !81, inlinedAt: !216)
!216 = distinct !DILocation(line: 276, column: 5, scope: !111, inlinedAt: !214)
!217 = !DILocation(line: 152, column: 7, scope: !81, inlinedAt: !216)
!218 = !DILocation(line: 154, column: 1, scope: !72, inlinedAt: !216)
!219 = !DILocation(line: 433, column: 1, scope: !173, inlinedAt: !201)
!220 = !DILocation(line: 744, column: 13, scope: !199)
!221 = !DILocation(line: 747, column: 1, scope: !199)
!222 = distinct !DISubprogram(name: "isr1", scope: !3, file: !3, line: 751, type: !107, scopeLine: 752, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!223 = !DILocation(line: 754, column: 23, scope: !222)
!224 = !DILocation(line: 420, column: 9, scope: !178, inlinedAt: !225)
!225 = distinct !DILocation(line: 755, column: 9, scope: !222)
!226 = !DILocation(line: 420, column: 9, scope: !179, inlinedAt: !225)
!227 = !DILocation(line: 421, column: 12, scope: !182, inlinedAt: !225)
!228 = !DILocation(line: 421, column: 11, scope: !183, inlinedAt: !225)
!229 = !DILocation(line: 424, column: 26, scope: !186, inlinedAt: !225)
!230 = !DILocation(line: 426, column: 13, scope: !188, inlinedAt: !225)
!231 = !DILocation(line: 426, column: 27, scope: !188, inlinedAt: !225)
!232 = !DILocation(line: 426, column: 13, scope: !186, inlinedAt: !225)
!233 = !DILocation(line: 427, column: 28, scope: !192, inlinedAt: !225)
!234 = !DILocation(line: 428, column: 9, scope: !192, inlinedAt: !225)
!235 = !DILocation(line: 429, column: 7, scope: !186, inlinedAt: !225)
!236 = !DILocation(line: 430, column: 5, scope: !183, inlinedAt: !225)
!237 = !DILocation(line: 276, column: 16, scope: !111, inlinedAt: !238)
!238 = distinct !DILocation(line: 431, column: 6, scope: !179, inlinedAt: !225)
!239 = !DILocation(line: 152, column: 9, scope: !81, inlinedAt: !240)
!240 = distinct !DILocation(line: 276, column: 5, scope: !111, inlinedAt: !238)
!241 = !DILocation(line: 152, column: 7, scope: !81, inlinedAt: !240)
!242 = !DILocation(line: 154, column: 1, scope: !72, inlinedAt: !240)
!243 = !DILocation(line: 433, column: 1, scope: !173, inlinedAt: !225)
!244 = !DILocation(line: 756, column: 26, scope: !222)
!245 = !DILocation(line: 758, column: 3, scope: !222)
!246 = !DILocation(line: 762, column: 8, scope: !247)
!247 = distinct !DILexicalBlock(scope: !248, file: !3, line: 762, column: 8)
!248 = distinct !DILexicalBlock(scope: !222, file: !3, line: 758, column: 6)
!249 = !DILocation(line: 762, column: 25, scope: !247)
!250 = !DILocation(line: 762, column: 8, scope: !248)
!251 = !DILocation(line: 763, column: 4, scope: !252)
!252 = distinct !DILexicalBlock(scope: !253, file: !3, line: 763, column: 4)
!253 = distinct !DILexicalBlock(scope: !254, file: !3, line: 763, column: 4)
!254 = distinct !DILexicalBlock(scope: !247, file: !3, line: 762, column: 32)
!255 = !DILocation(line: 768, column: 17, scope: !248)
!256 = !DILocation(line: 162, column: 7, scope: !92, inlinedAt: !257)
!257 = distinct !DILocation(line: 768, column: 4, scope: !248)
!258 = !DILocation(line: 164, column: 1, scope: !85, inlinedAt: !257)
!259 = !DILocation(line: 769, column: 21, scope: !248)
!260 = !DILocation(line: 770, column: 3, scope: !248)
!261 = !DILocation(line: 771, column: 13, scope: !222)
!262 = !DILocation(line: 774, column: 1, scope: !222)
!263 = distinct !DISubprogram(name: "isr2", scope: !3, file: !3, line: 779, type: !107, scopeLine: 780, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!264 = !DILocation(line: 782, column: 23, scope: !263)
!265 = !DILocation(line: 420, column: 9, scope: !178, inlinedAt: !266)
!266 = distinct !DILocation(line: 783, column: 9, scope: !263)
!267 = !DILocation(line: 420, column: 9, scope: !179, inlinedAt: !266)
!268 = !DILocation(line: 421, column: 12, scope: !182, inlinedAt: !266)
!269 = !DILocation(line: 421, column: 11, scope: !183, inlinedAt: !266)
!270 = !DILocation(line: 424, column: 26, scope: !186, inlinedAt: !266)
!271 = !DILocation(line: 426, column: 13, scope: !188, inlinedAt: !266)
!272 = !DILocation(line: 426, column: 27, scope: !188, inlinedAt: !266)
!273 = !DILocation(line: 426, column: 13, scope: !186, inlinedAt: !266)
!274 = !DILocation(line: 427, column: 28, scope: !192, inlinedAt: !266)
!275 = !DILocation(line: 428, column: 9, scope: !192, inlinedAt: !266)
!276 = !DILocation(line: 429, column: 7, scope: !186, inlinedAt: !266)
!277 = !DILocation(line: 430, column: 5, scope: !183, inlinedAt: !266)
!278 = !DILocation(line: 276, column: 16, scope: !111, inlinedAt: !279)
!279 = distinct !DILocation(line: 431, column: 6, scope: !179, inlinedAt: !266)
!280 = !DILocation(line: 152, column: 9, scope: !81, inlinedAt: !281)
!281 = distinct !DILocation(line: 276, column: 5, scope: !111, inlinedAt: !279)
!282 = !DILocation(line: 152, column: 7, scope: !81, inlinedAt: !281)
!283 = !DILocation(line: 154, column: 1, scope: !72, inlinedAt: !281)
!284 = !DILocation(line: 433, column: 1, scope: !173, inlinedAt: !266)
!285 = !DILocation(line: 784, column: 26, scope: !263)
!286 = !DILocation(line: 786, column: 3, scope: !263)
!287 = !DILocation(line: 790, column: 8, scope: !288)
!288 = distinct !DILexicalBlock(scope: !289, file: !3, line: 790, column: 8)
!289 = distinct !DILexicalBlock(scope: !263, file: !3, line: 786, column: 6)
!290 = !DILocation(line: 790, column: 25, scope: !288)
!291 = !DILocation(line: 790, column: 8, scope: !289)
!292 = !DILocation(line: 791, column: 4, scope: !293)
!293 = distinct !DILexicalBlock(scope: !294, file: !3, line: 791, column: 4)
!294 = distinct !DILexicalBlock(scope: !295, file: !3, line: 791, column: 4)
!295 = distinct !DILexicalBlock(scope: !288, file: !3, line: 790, column: 32)
!296 = !DILocation(line: 796, column: 17, scope: !289)
!297 = !DILocation(line: 162, column: 7, scope: !92, inlinedAt: !298)
!298 = distinct !DILocation(line: 796, column: 4, scope: !289)
!299 = !DILocation(line: 164, column: 1, scope: !85, inlinedAt: !298)
!300 = !DILocation(line: 797, column: 21, scope: !289)
!301 = !DILocation(line: 798, column: 3, scope: !289)
!302 = !DILocation(line: 799, column: 13, scope: !263)
!303 = !DILocation(line: 801, column: 1, scope: !263)
!304 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 802, type: !107, scopeLine: 802, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!305 = !DILocation(line: 803, column: 18, scope: !304)
!306 = !DILocation(line: 804, column: 1, scope: !304)
!307 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 807, type: !308, scopeLine: 807, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!308 = !DISubroutineType(types: !309)
!309 = !{!8}
!310 = !DILocation(line: 809, column: 20, scope: !307)
!311 = !DILocation(line: 822, column: 3, scope: !307)
