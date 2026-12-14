; ModuleID = 'module_2_i8xx_tco_2.ll'
source_filename = "i8xx_tco_2.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@heartbeat = dso_local global i32 30, align 4, !dbg !0
@nowayout = dso_local global i32 0, align 4, !dbg !6
@tco_lock = dso_local global i32 0, align 4, !dbg !12
@tco1_cnt_b4 = dso_local global i32 0, align 4, !dbg !32
@tco1_rld = dso_local global i8 0, align 1, !dbg !22
@tco_expect_close = dso_local global i8 0, align 1, !dbg !17
@timer_alive = dso_local global i64 0, align 8, !dbg !14
@tco_write_buf = dso_local global i8 0, align 1, !dbg !20
@test_global_condition1 = dso_local global i32 0, align 4, !dbg !61
@test_global_var1 = dso_local global i32 0, align 4, !dbg !55
@test_global_condition2 = dso_local global i32 0, align 4, !dbg !63
@test_global_var2 = dso_local global i32 0, align 4, !dbg !57
@test_global_var3 = dso_local global i32 0, align 4, !dbg !59
@cnt1 = dso_local global i32 0, align 4, !dbg !40
@cnt2 = dso_local global i32 0, align 4, !dbg !42
@cnt3 = dso_local global i32 0, align 4, !dbg !44
@test_global_condition3 = dso_local global i32 0, align 4, !dbg !65
@cnt4 = dso_local global i32 0, align 4, !dbg !46
@test_global_condition4 = dso_local global i32 0, align 4, !dbg !67
@ACPIBASE = dso_local global i32 0, align 4, !dbg !9
@tco1_cnt_b0 = dso_local global i32 0, align 4, !dbg !24
@tco1_cnt_b1 = dso_local global i32 0, align 4, !dbg !26
@tco1_cnt_b2 = dso_local global i32 0, align 4, !dbg !28
@tco1_cnt_b3 = dso_local global i32 0, align 4, !dbg !30
@tco1_cnt_b5 = dso_local global i32 0, align 4, !dbg !34
@tco1_cnt_b6 = dso_local global i32 0, align 4, !dbg !36
@tco1_cnt_b7 = dso_local global i32 0, align 4, !dbg !38
@cnt5 = dso_local global i32 0, align 4, !dbg !48
@test_global_array = dso_local global [10000 x i32] zeroinitializer, align 16, !dbg !50
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [4 x void ()*] [void ()* @closer1, void ()* @closer2, void ()* @writer1, void ()* @writer2]
@__thread_functions__ = constant void ()** getelementptr inbounds ([4 x void ()*], [4 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 4
@__thread_priorities_internal_array = private constant [4 x i32] [i32 1, i32 2, i32 2, i32 3]
@__thread_priorities__ = constant i32* getelementptr inbounds ([4 x i32], [4 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_lock(i32 %l) #0 !dbg !73 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !76, metadata !DIExpression()), !dbg !77
  br label %do.body, !dbg !78

do.body:                                          ; preds = %entry
  br label %while.cond, !dbg !79

while.cond:                                       ; preds = %while.body, %do.body
  %0 = load i32, i32* %l.addr, align 4, !dbg !81
  %tobool = icmp ne i32 %0, 0, !dbg !79
  br i1 %tobool, label %while.body, label %while.end, !dbg !79

while.body:                                       ; preds = %while.cond
  br label %while.cond, !dbg !79, !llvm.loop !82

while.end:                                        ; preds = %while.cond
  br label %do.end, !dbg !85

do.end:                                           ; preds = %while.end
  ret void, !dbg !86
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_unlock(i32 %l) #0 !dbg !87 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !88, metadata !DIExpression()), !dbg !89
  br label %do.body, !dbg !90

do.body:                                          ; preds = %entry
  store i32 0, i32* %l.addr, align 4, !dbg !91
  br label %do.end, !dbg !93

do.end:                                           ; preds = %do.body
  ret void, !dbg !94
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @outb(i32 %v, i32 %l) #0 !dbg !95 {
entry:
  %v.addr = alloca i32, align 4
  %l.addr = alloca i32, align 4
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !98, metadata !DIExpression()), !dbg !99
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !100, metadata !DIExpression()), !dbg !101
  br label %do.body, !dbg !102

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %v.addr, align 4, !dbg !103
  store i32 %0, i32* %l.addr, align 4, !dbg !105
  br label %do.end, !dbg !106

do.end:                                           ; preds = %do.body
  ret void, !dbg !107
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @clear_bit(i32 %unused, i32 %v) #0 !dbg !108 {
entry:
  %unused.addr = alloca i32, align 4
  %v.addr = alloca i32, align 4
  store i32 %unused, i32* %unused.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %unused.addr, metadata !109, metadata !DIExpression()), !dbg !110
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !111, metadata !DIExpression()), !dbg !112
  br label %do.body, !dbg !113

do.body:                                          ; preds = %entry
  store i32 0, i32* %v.addr, align 4, !dbg !114
  br label %do.end, !dbg !116

do.end:                                           ; preds = %do.body
  ret void, !dbg !117
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local zeroext i8 @seconds_to_ticks(i32 %seconds) #0 !dbg !118 {
entry:
  %seconds.addr = alloca i32, align 4
  store i32 %seconds, i32* %seconds.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %seconds.addr, metadata !122, metadata !DIExpression()), !dbg !123
  %0 = load i32, i32* %seconds.addr, align 4, !dbg !124
  %mul = mul nsw i32 %0, 10, !dbg !125
  %div = sdiv i32 %mul, 6, !dbg !126
  %conv = trunc i32 %div to i8, !dbg !127
  ret i8 %conv, !dbg !128
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @tco_timer_stop() #0 !dbg !129 {
entry:
  %val = alloca i8, align 1
  %val1 = alloca i8, align 1
  br label %do.body, !dbg !132

do.body:                                          ; preds = %entry
  call void @llvm.dbg.declare(metadata i8* %val, metadata !133, metadata !DIExpression()), !dbg !135
  call void @llvm.dbg.declare(metadata i8* %val1, metadata !136, metadata !DIExpression()), !dbg !137
  %0 = load i32, i32* @tco_lock, align 4, !dbg !138
  call void @spin_lock(i32 %0), !dbg !139
  store i32 1, i32* @tco1_cnt_b4, align 4, !dbg !140
  store i8 1, i8* %val, align 1, !dbg !141
  %1 = load i32, i32* @tco_lock, align 4, !dbg !142
  call void @spin_unlock(i32 %1), !dbg !143
  br label %do.end, !dbg !144

do.end:                                           ; preds = %do.body
  ret void, !dbg !145
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @tco_timer_keepalive() #0 !dbg !146 {
entry:
  br label %do.body, !dbg !147

do.body:                                          ; preds = %entry
  %0 = load i8, i8* @tco1_rld, align 1, !dbg !148
  %conv = sext i8 %0 to i32, !dbg !148
  call void @outb(i32 1, i32 %conv), !dbg !150
  br label %do.end, !dbg !151

do.end:                                           ; preds = %do.body
  ret void, !dbg !152
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @tco_timer_set_heartbeat(i32 %t) #0 !dbg !153 {
entry:
  %retval = alloca i32, align 4
  %t.addr = alloca i32, align 4
  %val = alloca i8, align 1
  %tmrval = alloca i8, align 1
  store i32 %t, i32* %t.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %t.addr, metadata !156, metadata !DIExpression()), !dbg !157
  call void @llvm.dbg.declare(metadata i8* %val, metadata !158, metadata !DIExpression()), !dbg !159
  call void @llvm.dbg.declare(metadata i8* %tmrval, metadata !160, metadata !DIExpression()), !dbg !161
  %0 = load i32, i32* %t.addr, align 4, !dbg !162
  %call = call zeroext i8 @seconds_to_ticks(i32 %0), !dbg !163
  store i8 %call, i8* %tmrval, align 1, !dbg !164
  %1 = load i8, i8* %tmrval, align 1, !dbg !165
  %conv = zext i8 %1 to i32, !dbg !165
  %cmp = icmp sgt i32 %conv, 63, !dbg !167
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !168

lor.lhs.false:                                    ; preds = %entry
  %2 = load i8, i8* %tmrval, align 1, !dbg !169
  %conv2 = zext i8 %2 to i32, !dbg !169
  %cmp3 = icmp slt i32 %conv2, 4, !dbg !170
  br i1 %cmp3, label %if.then, label %if.end, !dbg !171

if.then:                                          ; preds = %lor.lhs.false, %entry
  store i32 0, i32* %retval, align 4, !dbg !172
  br label %return, !dbg !172

if.end:                                           ; preds = %lor.lhs.false
  %3 = load i32, i32* @tco_lock, align 4, !dbg !173
  call void @spin_lock(i32 %3), !dbg !174
  store i8 0, i8* %val, align 1, !dbg !175
  %4 = load i8, i8* %val, align 1, !dbg !176
  %conv5 = zext i8 %4 to i32, !dbg !176
  %and = and i32 %conv5, 192, !dbg !176
  %conv6 = trunc i32 %and to i8, !dbg !176
  store i8 %conv6, i8* %val, align 1, !dbg !176
  %5 = load i8, i8* %tmrval, align 1, !dbg !177
  %conv7 = zext i8 %5 to i32, !dbg !177
  %6 = load i8, i8* %val, align 1, !dbg !178
  %conv8 = zext i8 %6 to i32, !dbg !178
  %or = or i32 %conv8, %conv7, !dbg !178
  %conv9 = trunc i32 %or to i8, !dbg !178
  store i8 %conv9, i8* %val, align 1, !dbg !178
  store i8 0, i8* %val, align 1, !dbg !179
  %7 = load i32, i32* @tco_lock, align 4, !dbg !180
  call void @spin_unlock(i32 %7), !dbg !181
  %8 = load i8, i8* %val, align 1, !dbg !182
  %conv10 = zext i8 %8 to i32, !dbg !182
  %and11 = and i32 %conv10, 63, !dbg !184
  %9 = load i8, i8* %tmrval, align 1, !dbg !185
  %conv12 = zext i8 %9 to i32, !dbg !185
  %cmp13 = icmp ne i32 %and11, %conv12, !dbg !186
  br i1 %cmp13, label %if.then15, label %if.end16, !dbg !187

if.then15:                                        ; preds = %if.end
  store i32 0, i32* %retval, align 4, !dbg !188
  br label %return, !dbg !188

if.end16:                                         ; preds = %if.end
  %10 = load i32, i32* %t.addr, align 4, !dbg !189
  store i32 %10, i32* @heartbeat, align 4, !dbg !190
  store i32 0, i32* %retval, align 4, !dbg !191
  br label %return, !dbg !191

return:                                           ; preds = %if.end16, %if.then15, %if.then
  %11 = load i32, i32* %retval, align 4, !dbg !192
  ret i32 %11, !dbg !192
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @i8xx_tco_release() #0 !dbg !193 {
entry:
  br label %do.body, !dbg !194

do.body:                                          ; preds = %entry
  %0 = load i8, i8* @tco_expect_close, align 1, !dbg !195
  %conv = sext i8 %0 to i32, !dbg !195
  %cmp = icmp ne i32 %conv, 42, !dbg !198
  br i1 %cmp, label %if.then, label %if.else, !dbg !199

if.then:                                          ; preds = %do.body
  br label %if.end, !dbg !200

if.else:                                          ; preds = %do.body
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %1 = load i64, i64* @timer_alive, align 8, !dbg !202
  %conv2 = trunc i64 %1 to i32, !dbg !202
  call void @clear_bit(i32 0, i32 %conv2), !dbg !203
  store i8 0, i8* @tco_expect_close, align 1, !dbg !204
  br label %do.end, !dbg !205

do.end:                                           ; preds = %if.end
  ret void, !dbg !206
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @i8xx_tco_write(i32 %len) #0 !dbg !207 {
entry:
  %len.addr = alloca i32, align 4
  store i32 %len, i32* %len.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %len.addr, metadata !208, metadata !DIExpression()), !dbg !209
  br label %do.body, !dbg !210

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %len.addr, align 4, !dbg !211
  %tobool = icmp ne i32 %0, 0, !dbg !211
  br i1 %tobool, label %if.then, label %if.end6, !dbg !214

if.then:                                          ; preds = %do.body
  %1 = load i32, i32* @nowayout, align 4, !dbg !215
  %tobool1 = icmp ne i32 %1, 0, !dbg !215
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !218

if.then2:                                         ; preds = %if.then
  store i8 0, i8* @tco_expect_close, align 1, !dbg !219
  %2 = load i8, i8* @tco_write_buf, align 1, !dbg !221
  %conv = sext i8 %2 to i32, !dbg !221
  %cmp = icmp eq i32 %conv, 86, !dbg !223
  br i1 %cmp, label %if.then4, label %if.end, !dbg !224

if.then4:                                         ; preds = %if.then2
  store i8 42, i8* @tco_expect_close, align 1, !dbg !225
  br label %if.end, !dbg !227

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !228

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !229

if.end6:                                          ; preds = %if.end5, %do.body
  call void @tco_timer_keepalive(), !dbg !230
  br label %do.end, !dbg !231

do.end:                                           ; preds = %if.end6
  ret void, !dbg !232
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @JudgeCondi() #0 !dbg !233 {
entry:
  %reader1 = alloca i32, align 4
  %reader2 = alloca i32, align 4
  %reader3 = alloca i32, align 4
  %reader4 = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %reader1, metadata !234, metadata !DIExpression()), !dbg !235
  call void @llvm.dbg.declare(metadata i32* %reader2, metadata !236, metadata !DIExpression()), !dbg !237
  call void @llvm.dbg.declare(metadata i32* %reader3, metadata !238, metadata !DIExpression()), !dbg !239
  call void @llvm.dbg.declare(metadata i32* %reader4, metadata !240, metadata !DIExpression()), !dbg !241
  %0 = load i32, i32* @test_global_condition1, align 4, !dbg !242
  %cmp = icmp eq i32 %0, 1, !dbg !244
  br i1 %cmp, label %if.then, label %if.end, !dbg !245

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @test_global_var1, align 4, !dbg !246
  store i32 %1, i32* %reader1, align 4, !dbg !247
  br label %if.end, !dbg !248

if.end:                                           ; preds = %if.then, %entry
  %2 = load i32, i32* @test_global_condition2, align 4, !dbg !249
  %cmp1 = icmp eq i32 %2, 1, !dbg !251
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !252

if.then2:                                         ; preds = %if.end
  %3 = load i32, i32* @test_global_var1, align 4, !dbg !253
  store i32 %3, i32* %reader2, align 4, !dbg !254
  br label %if.end3, !dbg !255

if.end3:                                          ; preds = %if.then2, %if.end
  %4 = load i32, i32* @test_global_var2, align 4, !dbg !256
  store i32 %4, i32* %reader3, align 4, !dbg !257
  %5 = load i32, i32* @test_global_var2, align 4, !dbg !258
  store i32 %5, i32* %reader4, align 4, !dbg !259
  ret void, !dbg !260
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer1() #0 !dbg !261 {
entry:
  call void @_sym_notify_basic_block(i64 108431568)
  %v.addr.i = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i8* null, i1 true), !dbg !262
  call void @__schedule__(i32 15, i32 755, i32 0, i32 1, i8* @tco_write_buf, i32 1), !dbg !262
  store i8 86, i8* @tco_write_buf, align 1, !dbg !262
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 1, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !263
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !263
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !263
  call void @__schedule__(i32 16, i32 421, i32 0, i32 0, i8* %4, i32 4), !dbg !263
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !263
  %6 = icmp eq i8* null, %3, !dbg !263
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !263

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !263
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !263
  br label %entry.split.split, !dbg !263

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !263
  %tobool.i = icmp ne i32 %5, 0, !dbg !263
  %10 = icmp eq i8* null, %9, !dbg !265
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !265

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 108611072, i32 0, i32 0, i32 421), !dbg !265
  br label %entry.split.split.split.split, !dbg !265

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !265

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 108611936), !dbg !266
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !266
  call void @__schedule__(i32 17, i32 422, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !266
  %12 = load i32, i32* @nowayout, align 4, !dbg !266
  %13 = icmp eq i8* null, %11, !dbg !266
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !266

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !266
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !266
  br label %if.then.i.split.split, !dbg !266

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !266
  %tobool1.i = icmp ne i32 %12, 0, !dbg !266
  %17 = icmp eq i8* null, %16, !dbg !267
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !267

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 108624880, i32 1, i32 0, i32 422), !dbg !267
  br label %if.then.i.split.split.split.split, !dbg !267

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !267

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 108612128), !dbg !268
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !268
  call void @__schedule__(i32 18, i32 425, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !268
  store i8 0, i8* @tco_expect_close, align 1, !dbg !268
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !269
  call void @__schedule__(i32 19, i32 427, i32 0, i32 0, i8* @tco_write_buf, i32 1), !dbg !269
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !269
  %20 = icmp eq i8* null, %18, !dbg !269
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !269

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !269
  br label %if.then2.i.split.split, !dbg !269

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !269
  %conv.i = sext i8 %19 to i32, !dbg !269
  %23 = icmp eq i8* null, %22, !dbg !270
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !270

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !270
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !270
  br label %if.then2.i.split.split.split.split, !dbg !270

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !270
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !270
  %27 = icmp eq i8* null, %26, !dbg !271
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !271

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 108625568, i32 2, i32 0, i32 427), !dbg !271
  br label %if.then2.i.split.split.split.split.split.split, !dbg !271

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !271

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108626080), !dbg !272
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !272
  call void @__schedule__(i32 20, i32 428, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !272
  store i8 42, i8* @tco_expect_close, align 1, !dbg !272
  br label %if.end.i, !dbg !273

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108625648), !dbg !274
  br label %if.end5.i, !dbg !274

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 108625840), !dbg !275
  br label %i8xx_tco_write.exit, !dbg !275

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 108624368), !dbg !276
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !276
  call void @__schedule__(i32 21, i32 278, i32 0, i32 0, i8* @tco1_rld, i32 1), !dbg !276
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !276
  %30 = icmp eq i8* null, %28, !dbg !276
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !276

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !276
  br label %i8xx_tco_write.exit.split.split, !dbg !276

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !276
  %conv.i1 = sext i8 %29 to i32, !dbg !276
  %33 = bitcast i32* %v.addr.i to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i1, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i to i64, !dbg !278
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !278
  %39 = bitcast i32* %v.addr.i to i8*, !dbg !278
  call void @__schedule__(i32 22, i32 154, i32 0, i32 0, i8* %39, i32 4), !dbg !278
  %40 = load i32, i32* %v.addr.i, align 4, !dbg !278
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !280
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !280
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !280
  call void @__schedule__(i32 23, i32 154, i32 0, i32 1, i8* %42, i32 4), !dbg !280
  store i32 %40, i32* %l.addr.i, align 4, !dbg !280
  %43 = bitcast i32* %v.addr.i to i8*, !dbg !281
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !281
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !282
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !283
  call void @__schedule__(i32 24, i32 757, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !283
  store i8 42, i8* @tco_expect_close, align 1, !dbg !283
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i1 true), !dbg !284
  call void @__schedule__(i32 25, i32 758, i32 0, i32 0, i8* @tco_expect_close, i32 1), !dbg !284
  %47 = load i8, i8* @tco_expect_close, align 1, !dbg !284
  %48 = icmp eq i8* null, %46, !dbg !284
  br i1 %48, label %i8xx_tco_write.exit.split.split.split.split, label %i8xx_tco_write.exit.split.split.split, !dbg !284

i8xx_tco_write.exit.split.split.split:            ; preds = %i8xx_tco_write.exit.split.split
  %49 = call i8* @_sym_build_sext(i8* %46, i8 24), !dbg !284
  br label %i8xx_tco_write.exit.split.split.split.split, !dbg !284

i8xx_tco_write.exit.split.split.split.split:      ; preds = %i8xx_tco_write.exit.split.split.split, %i8xx_tco_write.exit.split.split
  %50 = phi i8* [ null, %i8xx_tco_write.exit.split.split ], [ %49, %i8xx_tco_write.exit.split.split.split ], !dbg !284
  %conv = sext i8 %47 to i32, !dbg !284
  %51 = icmp eq i8* null, %50, !dbg !286
  br i1 %51, label %i8xx_tco_write.exit.split.split.split.split.split.split, label %i8xx_tco_write.exit.split.split.split.split.split, !dbg !286

i8xx_tco_write.exit.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split
  %52 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !286
  %53 = call i8* @_sym_build_equal(i8* %50, i8* %52), !dbg !286
  br label %i8xx_tco_write.exit.split.split.split.split.split.split, !dbg !286

i8xx_tco_write.exit.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split, %i8xx_tco_write.exit.split.split.split.split
  %54 = phi i8* [ null, %i8xx_tco_write.exit.split.split.split.split ], [ %53, %i8xx_tco_write.exit.split.split.split.split.split ], !dbg !286
  %cmp = icmp eq i32 %conv, 42, !dbg !286
  %55 = icmp eq i8* null, %54, !dbg !287
  br i1 %55, label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split, label %i8xx_tco_write.exit.split.split.split.split.split.split.split, !dbg !287

i8xx_tco_write.exit.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %54, i1 %cmp, i64 108433920, i32 3, i32 0, i32 758), !dbg !287
  br label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split, !dbg !287

i8xx_tco_write.exit.split.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split, %i8xx_tco_write.exit.split.split.split.split.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !287

if.then:                                          ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108432288), !dbg !288
  %56 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i1 true), !dbg !288
  call void @__schedule__(i32 26, i32 759, i32 0, i32 0, i8* bitcast (i32* @test_global_var3 to i8*), i32 4), !dbg !288
  %57 = load i32, i32* @test_global_var3, align 4, !dbg !288
  %58 = icmp eq i8* null, %56, !dbg !288
  br i1 %58, label %if.then.split.split, label %if.then.split, !dbg !288

if.then.split:                                    ; preds = %if.then
  %59 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !288
  %60 = call i8* @_sym_build_add(i8* %56, i8* %59), !dbg !288
  br label %if.then.split.split, !dbg !288

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %61 = phi i8* [ null, %if.then ], [ %60, %if.then.split ], !dbg !288
  %inc = add nsw i32 %57, 1, !dbg !288
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var3 to i64), i64 4, i8* %61, i1 true), !dbg !288
  call void @__schedule__(i32 27, i32 759, i32 0, i32 1, i8* bitcast (i32* @test_global_var3 to i8*), i32 4), !dbg !288
  store i32 %inc, i32* @test_global_var3, align 4, !dbg !288
  br label %if.end, !dbg !290

if.end:                                           ; preds = %if.then.split.split, %i8xx_tco_write.exit.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108432368), !dbg !291
  %62 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !291
  call void @__schedule__(i32 28, i32 762, i32 0, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !291
  %63 = load i32, i32* @cnt1, align 4, !dbg !291
  %64 = icmp eq i8* null, %62, !dbg !291
  br i1 %64, label %if.end.split.split, label %if.end.split, !dbg !291

if.end.split:                                     ; preds = %if.end
  %65 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !291
  %66 = call i8* @_sym_build_add(i8* %62, i8* %65), !dbg !291
  br label %if.end.split.split, !dbg !291

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %67 = phi i8* [ null, %if.end ], [ %66, %if.end.split ], !dbg !291
  %inc2 = add nsw i32 %63, 1, !dbg !291
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %67, i1 true), !dbg !291
  call void @__schedule__(i32 29, i32 762, i32 0, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !291
  store i32 %inc2, i32* @cnt1, align 4, !dbg !291
  call void @__schedule__(i32 -1, i32 764, i32 0, i32 3, i8* null, i32 -1), !dbg !292
  ret void, !dbg !292
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer2() #0 !dbg !293 {
entry:
  call void @_sym_notify_basic_block(i64 108435152)
  %v.addr.i6 = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %unused.addr.i = alloca i32, align 4
  %v.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i8* null, i1 true), !dbg !294
  call void @__schedule__(i32 30, i32 768, i32 1, i32 1, i8* @tco_write_buf, i32 1), !dbg !294
  store i8 86, i8* @tco_write_buf, align 1, !dbg !294
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 1, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !295
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !295
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !295
  call void @__schedule__(i32 31, i32 421, i32 1, i32 0, i8* %4, i32 4), !dbg !295
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !295
  %6 = icmp eq i8* null, %3, !dbg !295
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !295

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !295
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !295
  br label %entry.split.split, !dbg !295

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !295
  %tobool.i = icmp ne i32 %5, 0, !dbg !295
  %10 = icmp eq i8* null, %9, !dbg !297
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !297

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 108618752, i32 4, i32 1, i32 421), !dbg !297
  br label %entry.split.split.split.split, !dbg !297

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !297

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 108619152), !dbg !298
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !298
  call void @__schedule__(i32 32, i32 422, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !298
  %12 = load i32, i32* @nowayout, align 4, !dbg !298
  %13 = icmp eq i8* null, %11, !dbg !298
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !298

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !298
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !298
  br label %if.then.i.split.split, !dbg !298

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !298
  %tobool1.i = icmp ne i32 %12, 0, !dbg !298
  %17 = icmp eq i8* null, %16, !dbg !299
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !299

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 108619680, i32 5, i32 1, i32 422), !dbg !299
  br label %if.then.i.split.split.split.split, !dbg !299

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !299

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 108619760), !dbg !300
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !300
  call void @__schedule__(i32 33, i32 425, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !300
  store i8 0, i8* @tco_expect_close, align 1, !dbg !300
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !301
  call void @__schedule__(i32 34, i32 427, i32 1, i32 0, i8* @tco_write_buf, i32 1), !dbg !301
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !301
  %20 = icmp eq i8* null, %18, !dbg !301
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !301

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !301
  br label %if.then2.i.split.split, !dbg !301

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !301
  %conv.i = sext i8 %19 to i32, !dbg !301
  %23 = icmp eq i8* null, %22, !dbg !302
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !302

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !302
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !302
  br label %if.then2.i.split.split.split.split, !dbg !302

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !302
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !302
  %27 = icmp eq i8* null, %26, !dbg !303
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !303

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 108620528, i32 6, i32 1, i32 427), !dbg !303
  br label %if.then2.i.split.split.split.split.split.split, !dbg !303

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !303

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108402288), !dbg !304
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !304
  call void @__schedule__(i32 35, i32 428, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !304
  store i8 42, i8* @tco_expect_close, align 1, !dbg !304
  br label %if.end.i, !dbg !305

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108620640), !dbg !306
  br label %if.end5.i, !dbg !306

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 108620880), !dbg !307
  br label %i8xx_tco_write.exit, !dbg !307

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 108602016), !dbg !308
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !308
  call void @__schedule__(i32 36, i32 278, i32 1, i32 0, i8* @tco1_rld, i32 1), !dbg !308
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !308
  %30 = icmp eq i8* null, %28, !dbg !308
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !308

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !308
  br label %i8xx_tco_write.exit.split.split, !dbg !308

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !308
  %conv.i5 = sext i8 %29 to i32, !dbg !308
  %33 = bitcast i32* %v.addr.i6 to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i6 to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i6, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i5, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i6 to i64, !dbg !310
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !310
  %39 = bitcast i32* %v.addr.i6 to i8*, !dbg !310
  call void @__schedule__(i32 37, i32 154, i32 1, i32 0, i8* %39, i32 4), !dbg !310
  %40 = load i32, i32* %v.addr.i6, align 4, !dbg !310
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !312
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !312
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !312
  call void @__schedule__(i32 38, i32 154, i32 1, i32 1, i8* %42, i32 4), !dbg !312
  store i32 %40, i32* %l.addr.i, align 4, !dbg !312
  %43 = bitcast i32* %v.addr.i6 to i8*, !dbg !313
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !313
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !314
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !315
  call void @__schedule__(i32 39, i32 770, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !315
  store i8 42, i8* @tco_expect_close, align 1, !dbg !315
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i1 true), !dbg !316
  call void @__schedule__(i32 40, i32 371, i32 1, i32 0, i8* @tco_expect_close, i32 1), !dbg !316
  %47 = load i8, i8* @tco_expect_close, align 1, !dbg !316
  %48 = icmp eq i8* null, %46, !dbg !316
  br i1 %48, label %i8xx_tco_write.exit.split.split.split.split, label %i8xx_tco_write.exit.split.split.split, !dbg !316

i8xx_tco_write.exit.split.split.split:            ; preds = %i8xx_tco_write.exit.split.split
  %49 = call i8* @_sym_build_sext(i8* %46, i8 24), !dbg !316
  br label %i8xx_tco_write.exit.split.split.split.split, !dbg !316

i8xx_tco_write.exit.split.split.split.split:      ; preds = %i8xx_tco_write.exit.split.split.split, %i8xx_tco_write.exit.split.split
  %50 = phi i8* [ null, %i8xx_tco_write.exit.split.split ], [ %49, %i8xx_tco_write.exit.split.split.split ], !dbg !316
  %conv.i1 = sext i8 %47 to i32, !dbg !316
  %51 = icmp eq i8* null, %50, !dbg !318
  br i1 %51, label %i8xx_tco_write.exit.split.split.split.split.split.split, label %i8xx_tco_write.exit.split.split.split.split.split, !dbg !318

i8xx_tco_write.exit.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split
  %52 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !318
  %53 = call i8* @_sym_build_not_equal(i8* %50, i8* %52), !dbg !318
  br label %i8xx_tco_write.exit.split.split.split.split.split.split, !dbg !318

i8xx_tco_write.exit.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split, %i8xx_tco_write.exit.split.split.split.split
  %54 = phi i8* [ null, %i8xx_tco_write.exit.split.split.split.split ], [ %53, %i8xx_tco_write.exit.split.split.split.split.split ], !dbg !318
  %cmp.i2 = icmp ne i32 %conv.i1, 42, !dbg !318
  %55 = icmp eq i8* null, %54, !dbg !319
  br i1 %55, label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split, label %i8xx_tco_write.exit.split.split.split.split.split.split.split, !dbg !319

i8xx_tco_write.exit.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %54, i1 %cmp.i2, i64 108404608, i32 7, i32 1, i32 371), !dbg !319
  br label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split, !dbg !319

i8xx_tco_write.exit.split.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split, %i8xx_tco_write.exit.split.split.split.split.split.split
  br i1 %cmp.i2, label %if.then.i3, label %if.else.i, !dbg !319

if.then.i3:                                       ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108405808), !dbg !320
  br label %i8xx_tco_release.exit, !dbg !320

if.else.i:                                        ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108619072)
  br label %i8xx_tco_release.exit

i8xx_tco_release.exit:                            ; preds = %if.else.i, %if.then.i3
  call void @_sym_notify_basic_block(i64 108405600), !dbg !321
  %56 = call i8* @_sym_read_memory(i64 ptrtoint (i64* @timer_alive to i64), i64 8, i1 true), !dbg !321
  call void @__schedule__(i32 41, i32 377, i32 1, i32 0, i8* bitcast (i64* @timer_alive to i8*), i32 8), !dbg !321
  %57 = load i64, i64* @timer_alive, align 8, !dbg !321
  %58 = icmp eq i8* null, %56, !dbg !321
  br i1 %58, label %i8xx_tco_release.exit.split.split, label %i8xx_tco_release.exit.split, !dbg !321

i8xx_tco_release.exit.split:                      ; preds = %i8xx_tco_release.exit
  %59 = call i8* @_sym_build_trunc(i8* %56, i8 32), !dbg !321
  br label %i8xx_tco_release.exit.split.split, !dbg !321

i8xx_tco_release.exit.split.split:                ; preds = %i8xx_tco_release.exit.split, %i8xx_tco_release.exit
  %60 = phi i8* [ null, %i8xx_tco_release.exit ], [ %59, %i8xx_tco_release.exit.split ], !dbg !321
  %conv2.i = trunc i64 %57 to i32, !dbg !321
  %61 = bitcast i32* %unused.addr.i to i8*
  %62 = bitcast i32* %v.addr.i to i8*
  %63 = ptrtoint i32* %unused.addr.i to i64
  call void @_sym_write_memory(i64 %63, i64 4, i8* null, i1 true)
  store i32 0, i32* %unused.addr.i, align 4
  %64 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %64, i64 4, i8* %60, i1 true)
  store i32 %conv2.i, i32* %v.addr.i, align 4
  %65 = ptrtoint i32* %v.addr.i to i64, !dbg !322
  call void @_sym_write_memory(i64 %65, i64 4, i8* null, i1 true), !dbg !322
  %66 = bitcast i32* %v.addr.i to i8*, !dbg !322
  call void @__schedule__(i32 42, i32 164, i32 1, i32 1, i8* %66, i32 4), !dbg !322
  store i32 0, i32* %v.addr.i, align 4, !dbg !322
  %67 = bitcast i32* %unused.addr.i to i8*, !dbg !324
  %68 = bitcast i32* %v.addr.i to i8*, !dbg !324
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !325
  call void @__schedule__(i32 43, i32 378, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !325
  store i8 0, i8* @tco_expect_close, align 1, !dbg !325
  %69 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !326
  call void @__schedule__(i32 44, i32 772, i32 1, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !326
  %70 = load i32, i32* @cnt2, align 4, !dbg !326
  %71 = icmp eq i8* null, %69, !dbg !326
  br i1 %71, label %i8xx_tco_release.exit.split.split.split.split, label %i8xx_tco_release.exit.split.split.split, !dbg !326

i8xx_tco_release.exit.split.split.split:          ; preds = %i8xx_tco_release.exit.split.split
  %72 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !326
  %73 = call i8* @_sym_build_add(i8* %69, i8* %72), !dbg !326
  br label %i8xx_tco_release.exit.split.split.split.split, !dbg !326

i8xx_tco_release.exit.split.split.split.split:    ; preds = %i8xx_tco_release.exit.split.split.split, %i8xx_tco_release.exit.split.split
  %74 = phi i8* [ null, %i8xx_tco_release.exit.split.split ], [ %73, %i8xx_tco_release.exit.split.split.split ], !dbg !326
  %inc = add nsw i32 %70, 1, !dbg !326
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %74, i1 true), !dbg !326
  call void @__schedule__(i32 45, i32 772, i32 1, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !326
  store i32 %inc, i32* @cnt2, align 4, !dbg !326
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i8* null, i1 true), !dbg !327
  call void @__schedule__(i32 46, i32 773, i32 1, i32 1, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !327
  store i32 17, i32* @test_global_var1, align 4, !dbg !327
  call void @__schedule__(i32 -1, i32 775, i32 1, i32 3, i8* null, i32 -1), !dbg !328
  ret void, !dbg !328
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer1() #0 !dbg !329 {
entry:
  call void @_sym_notify_basic_block(i64 108437392)
  %v.addr.i = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 0, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !330
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !330
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !330
  call void @__schedule__(i32 47, i32 421, i32 2, i32 0, i8* %4, i32 4), !dbg !330
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !330
  %6 = icmp eq i8* null, %3, !dbg !330
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !330

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !330
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !330
  br label %entry.split.split, !dbg !330

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !330
  %tobool.i = icmp ne i32 %5, 0, !dbg !330
  %10 = icmp eq i8* null, %9, !dbg !332
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !332

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 108641904, i32 8, i32 2, i32 421), !dbg !332
  br label %entry.split.split.split.split, !dbg !332

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !332

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 108642304), !dbg !333
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !333
  call void @__schedule__(i32 48, i32 422, i32 2, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !333
  %12 = load i32, i32* @nowayout, align 4, !dbg !333
  %13 = icmp eq i8* null, %11, !dbg !333
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !333

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !333
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !333
  br label %if.then.i.split.split, !dbg !333

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !333
  %tobool1.i = icmp ne i32 %12, 0, !dbg !333
  %17 = icmp eq i8* null, %16, !dbg !334
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !334

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 108642832, i32 9, i32 2, i32 422), !dbg !334
  br label %if.then.i.split.split.split.split, !dbg !334

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !334

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 108642912), !dbg !335
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !335
  call void @__schedule__(i32 49, i32 425, i32 2, i32 1, i8* @tco_expect_close, i32 1), !dbg !335
  store i8 0, i8* @tco_expect_close, align 1, !dbg !335
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !336
  call void @__schedule__(i32 50, i32 427, i32 2, i32 0, i8* @tco_write_buf, i32 1), !dbg !336
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !336
  %20 = icmp eq i8* null, %18, !dbg !336
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !336

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !336
  br label %if.then2.i.split.split, !dbg !336

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !336
  %conv.i = sext i8 %19 to i32, !dbg !336
  %23 = icmp eq i8* null, %22, !dbg !337
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !337

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !337
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !337
  br label %if.then2.i.split.split.split.split, !dbg !337

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !337
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !337
  %27 = icmp eq i8* null, %26, !dbg !338
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !338

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 108643680, i32 10, i32 2, i32 427), !dbg !338
  br label %if.then2.i.split.split.split.split.split.split, !dbg !338

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !338

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108644272), !dbg !339
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !339
  call void @__schedule__(i32 51, i32 428, i32 2, i32 1, i8* @tco_expect_close, i32 1), !dbg !339
  store i8 42, i8* @tco_expect_close, align 1, !dbg !339
  br label %if.end.i, !dbg !340

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108643792), !dbg !341
  br label %if.end5.i, !dbg !341

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 108644032), !dbg !342
  br label %i8xx_tco_write.exit, !dbg !342

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 108601936), !dbg !343
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !343
  call void @__schedule__(i32 52, i32 278, i32 2, i32 0, i8* @tco1_rld, i32 1), !dbg !343
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !343
  %30 = icmp eq i8* null, %28, !dbg !343
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !343

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !343
  br label %i8xx_tco_write.exit.split.split, !dbg !343

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !343
  %conv.i1 = sext i8 %29 to i32, !dbg !343
  %33 = bitcast i32* %v.addr.i to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i1, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i to i64, !dbg !345
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !345
  %39 = bitcast i32* %v.addr.i to i8*, !dbg !345
  call void @__schedule__(i32 53, i32 154, i32 2, i32 0, i8* %39, i32 4), !dbg !345
  %40 = load i32, i32* %v.addr.i, align 4, !dbg !345
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !347
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !347
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !347
  call void @__schedule__(i32 54, i32 154, i32 2, i32 1, i8* %42, i32 4), !dbg !347
  store i32 %40, i32* %l.addr.i, align 4, !dbg !347
  %43 = bitcast i32* %v.addr.i to i8*, !dbg !348
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !348
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !349
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !350
  call void @__schedule__(i32 55, i32 780, i32 2, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !350
  %47 = load i32, i32* @cnt3, align 4, !dbg !350
  %48 = icmp eq i8* null, %46, !dbg !350
  br i1 %48, label %i8xx_tco_write.exit.split.split.split.split, label %i8xx_tco_write.exit.split.split.split, !dbg !350

i8xx_tco_write.exit.split.split.split:            ; preds = %i8xx_tco_write.exit.split.split
  %49 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !350
  %50 = call i8* @_sym_build_add(i8* %46, i8* %49), !dbg !350
  br label %i8xx_tco_write.exit.split.split.split.split, !dbg !350

i8xx_tco_write.exit.split.split.split.split:      ; preds = %i8xx_tco_write.exit.split.split.split, %i8xx_tco_write.exit.split.split
  %51 = phi i8* [ null, %i8xx_tco_write.exit.split.split ], [ %50, %i8xx_tco_write.exit.split.split.split ], !dbg !350
  %inc = add nsw i32 %47, 1, !dbg !350
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %51, i1 true), !dbg !350
  call void @__schedule__(i32 56, i32 780, i32 2, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !350
  store i32 %inc, i32* @cnt3, align 4, !dbg !350
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i8* null, i1 true), !dbg !351
  call void @__schedule__(i32 57, i32 781, i32 2, i32 1, i8* bitcast (i32* @test_global_condition3 to i8*), i32 4), !dbg !351
  store i32 0, i32* @test_global_condition3, align 4, !dbg !351
  call void @__schedule__(i32 -1, i32 783, i32 2, i32 3, i8* null, i32 -1), !dbg !352
  ret void, !dbg !352
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer2() #0 !dbg !353 {
entry:
  call void @_sym_notify_basic_block(i64 108438864)
  %v.addr.i = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 0, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !354
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !354
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !354
  call void @__schedule__(i32 58, i32 421, i32 3, i32 0, i8* %4, i32 4), !dbg !354
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !354
  %6 = icmp eq i8* null, %3, !dbg !354
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !354

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !354
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !354
  br label %entry.split.split, !dbg !354

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !354
  %tobool.i = icmp ne i32 %5, 0, !dbg !354
  %10 = icmp eq i8* null, %9, !dbg !356
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !356

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 108650400, i32 11, i32 3, i32 421), !dbg !356
  br label %entry.split.split.split.split, !dbg !356

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !356

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 108650800), !dbg !357
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !357
  call void @__schedule__(i32 59, i32 422, i32 3, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !357
  %12 = load i32, i32* @nowayout, align 4, !dbg !357
  %13 = icmp eq i8* null, %11, !dbg !357
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !357

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !357
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !357
  br label %if.then.i.split.split, !dbg !357

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !357
  %tobool1.i = icmp ne i32 %12, 0, !dbg !357
  %17 = icmp eq i8* null, %16, !dbg !358
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !358

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 108651328, i32 12, i32 3, i32 422), !dbg !358
  br label %if.then.i.split.split.split.split, !dbg !358

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !358

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 108651408), !dbg !359
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !359
  call void @__schedule__(i32 60, i32 425, i32 3, i32 1, i8* @tco_expect_close, i32 1), !dbg !359
  store i8 0, i8* @tco_expect_close, align 1, !dbg !359
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !360
  call void @__schedule__(i32 61, i32 427, i32 3, i32 0, i8* @tco_write_buf, i32 1), !dbg !360
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !360
  %20 = icmp eq i8* null, %18, !dbg !360
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !360

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !360
  br label %if.then2.i.split.split, !dbg !360

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !360
  %conv.i = sext i8 %19 to i32, !dbg !360
  %23 = icmp eq i8* null, %22, !dbg !361
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !361

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !361
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !361
  br label %if.then2.i.split.split.split.split, !dbg !361

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !361
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !361
  %27 = icmp eq i8* null, %26, !dbg !362
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !362

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 108652176, i32 13, i32 3, i32 427), !dbg !362
  br label %if.then2.i.split.split.split.split.split.split, !dbg !362

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !362

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108652768), !dbg !363
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !363
  call void @__schedule__(i32 62, i32 428, i32 3, i32 1, i8* @tco_expect_close, i32 1), !dbg !363
  store i8 42, i8* @tco_expect_close, align 1, !dbg !363
  br label %if.end.i, !dbg !364

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108652288), !dbg !365
  br label %if.end5.i, !dbg !365

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 108652528), !dbg !366
  br label %i8xx_tco_write.exit, !dbg !366

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 108611856), !dbg !367
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !367
  call void @__schedule__(i32 63, i32 278, i32 3, i32 0, i8* @tco1_rld, i32 1), !dbg !367
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !367
  %30 = icmp eq i8* null, %28, !dbg !367
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !367

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !367
  br label %i8xx_tco_write.exit.split.split, !dbg !367

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !367
  %conv.i1 = sext i8 %29 to i32, !dbg !367
  %33 = bitcast i32* %v.addr.i to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i1, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i to i64, !dbg !369
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !369
  %39 = bitcast i32* %v.addr.i to i8*, !dbg !369
  call void @__schedule__(i32 64, i32 154, i32 3, i32 0, i8* %39, i32 4), !dbg !369
  %40 = load i32, i32* %v.addr.i, align 4, !dbg !369
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !371
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !371
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !371
  call void @__schedule__(i32 65, i32 154, i32 3, i32 1, i8* %42, i32 4), !dbg !371
  store i32 %40, i32* %l.addr.i, align 4, !dbg !371
  %43 = bitcast i32* %v.addr.i to i8*, !dbg !372
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !372
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !373
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i1 true), !dbg !374
  call void @__schedule__(i32 66, i32 788, i32 3, i32 0, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !374
  %47 = load i32, i32* @cnt4, align 4, !dbg !374
  %48 = icmp eq i8* null, %46, !dbg !374
  br i1 %48, label %i8xx_tco_write.exit.split.split.split.split, label %i8xx_tco_write.exit.split.split.split, !dbg !374

i8xx_tco_write.exit.split.split.split:            ; preds = %i8xx_tco_write.exit.split.split
  %49 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !374
  %50 = call i8* @_sym_build_add(i8* %46, i8* %49), !dbg !374
  br label %i8xx_tco_write.exit.split.split.split.split, !dbg !374

i8xx_tco_write.exit.split.split.split.split:      ; preds = %i8xx_tco_write.exit.split.split.split, %i8xx_tco_write.exit.split.split
  %51 = phi i8* [ null, %i8xx_tco_write.exit.split.split ], [ %50, %i8xx_tco_write.exit.split.split.split ], !dbg !374
  %inc = add nsw i32 %47, 1, !dbg !374
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt4 to i64), i64 4, i8* %51, i1 true), !dbg !374
  call void @__schedule__(i32 67, i32 788, i32 3, i32 1, i8* bitcast (i32* @cnt4 to i8*), i32 4), !dbg !374
  store i32 %inc, i32* @cnt4, align 4, !dbg !374
  %52 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i1 true), !dbg !375
  call void @__schedule__(i32 68, i32 789, i32 3, i32 0, i8* bitcast (i32* @test_global_condition3 to i8*), i32 4), !dbg !375
  %53 = load i32, i32* @test_global_condition3, align 4, !dbg !375
  %54 = icmp eq i8* null, %52, !dbg !377
  br i1 %54, label %i8xx_tco_write.exit.split.split.split.split.split.split, label %i8xx_tco_write.exit.split.split.split.split.split, !dbg !377

i8xx_tco_write.exit.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split
  %55 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !377
  %56 = call i8* @_sym_build_equal(i8* %52, i8* %55), !dbg !377
  br label %i8xx_tco_write.exit.split.split.split.split.split.split, !dbg !377

i8xx_tco_write.exit.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split, %i8xx_tco_write.exit.split.split.split.split
  %57 = phi i8* [ null, %i8xx_tco_write.exit.split.split.split.split ], [ %56, %i8xx_tco_write.exit.split.split.split.split.split ], !dbg !377
  %cmp = icmp eq i32 %53, 0, !dbg !377
  %58 = icmp eq i8* null, %57, !dbg !378
  br i1 %58, label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split, label %i8xx_tco_write.exit.split.split.split.split.split.split.split, !dbg !378

i8xx_tco_write.exit.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %57, i1 %cmp, i64 108384944, i32 14, i32 3, i32 789), !dbg !378
  br label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split, !dbg !378

i8xx_tco_write.exit.split.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split, %i8xx_tco_write.exit.split.split.split.split.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !378

if.then:                                          ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108383376), !dbg !379
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i8* null, i1 true), !dbg !379
  call void @__schedule__(i32 69, i32 789, i32 3, i32 1, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !379
  store i32 34, i32* @test_global_var2, align 4, !dbg !379
  br label %if.end, !dbg !380

if.end:                                           ; preds = %if.then, %i8xx_tco_write.exit.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 108383456), !dbg !381
  call void @__schedule__(i32 -1, i32 791, i32 3, i32 3, i8* null, i32 -1), !dbg !381
  ret void, !dbg !381
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer3(i8* %unused) #0 !dbg !382 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !386, metadata !DIExpression()), !dbg !387
  br label %while.body, !dbg !388

while.body:                                       ; preds = %while.body, %entry
  call void @i8xx_tco_write(i32 0), !dbg !389
  br label %while.body, !dbg !388, !llvm.loop !391
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer4(i8* %unused) #0 !dbg !393 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !394, metadata !DIExpression()), !dbg !395
  br label %while.body, !dbg !396

while.body:                                       ; preds = %while.body, %entry
  call void @i8xx_tco_write(i32 0), !dbg !397
  br label %while.body, !dbg !396, !llvm.loop !399
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer5(i8* %unused) #0 !dbg !401 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !402, metadata !DIExpression()), !dbg !403
  call void @i8xx_tco_write(i32 0), !dbg !404
  ret i8* null, !dbg !405
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer6(i8* %unused) #0 !dbg !406 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !407, metadata !DIExpression()), !dbg !408
  call void @i8xx_tco_write(i32 0), !dbg !409
  ret i8* null, !dbg !410
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer7(i8* %unused) #0 !dbg !411 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !412, metadata !DIExpression()), !dbg !413
  call void @i8xx_tco_write(i32 0), !dbg !414
  ret i8* null, !dbg !415
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer8(i8* %unused) #0 !dbg !416 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !417, metadata !DIExpression()), !dbg !418
  call void @i8xx_tco_write(i32 0), !dbg !419
  ret i8* null, !dbg !420
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer9(i8* %unused) #0 !dbg !421 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !422, metadata !DIExpression()), !dbg !423
  call void @i8xx_tco_write(i32 0), !dbg !424
  ret i8* null, !dbg !425
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer10(i8* %unused) #0 !dbg !426 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !427, metadata !DIExpression()), !dbg !428
  call void @i8xx_tco_write(i32 0), !dbg !429
  ret i8* null, !dbg !430
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer11(i8* %unused) #0 !dbg !431 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !432, metadata !DIExpression()), !dbg !433
  call void @i8xx_tco_write(i32 0), !dbg !434
  ret i8* null, !dbg !435
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer12(i8* %unused) #0 !dbg !436 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !437, metadata !DIExpression()), !dbg !438
  call void @i8xx_tco_write(i32 0), !dbg !439
  ret i8* null, !dbg !440
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer13(i8* %unused) #0 !dbg !441 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !442, metadata !DIExpression()), !dbg !443
  call void @i8xx_tco_write(i32 0), !dbg !444
  ret i8* null, !dbg !445
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer14(i8* %unused) #0 !dbg !446 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !447, metadata !DIExpression()), !dbg !448
  call void @i8xx_tco_write(i32 0), !dbg !449
  ret i8* null, !dbg !450
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer15(i8* %unused) #0 !dbg !451 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !452, metadata !DIExpression()), !dbg !453
  call void @i8xx_tco_write(i32 0), !dbg !454
  ret i8* null, !dbg !455
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer16(i8* %unused) #0 !dbg !456 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !457, metadata !DIExpression()), !dbg !458
  call void @i8xx_tco_write(i32 0), !dbg !459
  ret i8* null, !dbg !460
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer17(i8* %unused) #0 !dbg !461 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !462, metadata !DIExpression()), !dbg !463
  call void @i8xx_tco_write(i32 0), !dbg !464
  ret i8* null, !dbg !465
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer18(i8* %unused) #0 !dbg !466 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !467, metadata !DIExpression()), !dbg !468
  call void @i8xx_tco_write(i32 0), !dbg !469
  ret i8* null, !dbg !470
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer19(i8* %unused) #0 !dbg !471 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !472, metadata !DIExpression()), !dbg !473
  call void @i8xx_tco_write(i32 0), !dbg !474
  ret i8* null, !dbg !475
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer20(i8* %unused) #0 !dbg !476 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !477, metadata !DIExpression()), !dbg !478
  call void @i8xx_tco_write(i32 0), !dbg !479
  ret i8* null, !dbg !480
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer21(i8* %unused) #0 !dbg !481 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !482, metadata !DIExpression()), !dbg !483
  call void @i8xx_tco_write(i32 0), !dbg !484
  ret i8* null, !dbg !485
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer22(i8* %unused) #0 !dbg !486 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !487, metadata !DIExpression()), !dbg !488
  call void @i8xx_tco_write(i32 0), !dbg !489
  ret i8* null, !dbg !490
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer23(i8* %unused) #0 !dbg !491 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !492, metadata !DIExpression()), !dbg !493
  call void @i8xx_tco_write(i32 0), !dbg !494
  ret i8* null, !dbg !495
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer24(i8* %unused) #0 !dbg !496 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !497, metadata !DIExpression()), !dbg !498
  call void @i8xx_tco_write(i32 0), !dbg !499
  ret i8* null, !dbg !500
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer25(i8* %unused) #0 !dbg !501 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !502, metadata !DIExpression()), !dbg !503
  call void @i8xx_tco_write(i32 0), !dbg !504
  ret i8* null, !dbg !505
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer26(i8* %unused) #0 !dbg !506 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !507, metadata !DIExpression()), !dbg !508
  call void @i8xx_tco_write(i32 0), !dbg !509
  ret i8* null, !dbg !510
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer27(i8* %unused) #0 !dbg !511 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !512, metadata !DIExpression()), !dbg !513
  call void @i8xx_tco_write(i32 0), !dbg !514
  ret i8* null, !dbg !515
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer28(i8* %unused) #0 !dbg !516 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !517, metadata !DIExpression()), !dbg !518
  call void @i8xx_tco_write(i32 0), !dbg !519
  ret i8* null, !dbg !520
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer29(i8* %unused) #0 !dbg !521 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !522, metadata !DIExpression()), !dbg !523
  call void @i8xx_tco_write(i32 0), !dbg !524
  ret i8* null, !dbg !525
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i8* @writer30(i8* %unused) #0 !dbg !526 {
entry:
  %unused.addr = alloca i8*, align 8
  store i8* %unused, i8** %unused.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %unused.addr, metadata !527, metadata !DIExpression()), !dbg !528
  call void @i8xx_tco_write(i32 0), !dbg !529
  ret i8* null, !dbg !530
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !531 {
entry:
  call void @_sym_notify_basic_block(i64 108505392), !dbg !532
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i8* null, i1 true), !dbg !532
  store i32 1, i32* @test_global_condition1, align 4, !dbg !532
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i8* null, i1 true), !dbg !533
  store i32 1, i32* @test_global_condition2, align 4, !dbg !533
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i8* null, i1 true), !dbg !534
  store i32 1, i32* @test_global_condition3, align 4, !dbg !534
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i8* null, i1 true), !dbg !535
  store i32 1, i32* @test_global_condition4, align 4, !dbg !535
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !536
  store i8 0, i8* @tco_expect_close, align 1, !dbg !536
  call void @_sym_notify_call(i64 108509920), !dbg !537
  call void @JudgeCondi(), !dbg !537
  call void @_sym_notify_ret(i64 108509920), !dbg !538
  ret void, !dbg !538
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !539 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 1, i32* @test_global_condition1, align 4, !dbg !542
  store i32 1, i32* @test_global_condition2, align 4, !dbg !543
  store i32 1, i32* @test_global_condition3, align 4, !dbg !544
  store i32 1, i32* @test_global_condition4, align 4, !dbg !545
  store i8 0, i8* @tco_expect_close, align 1, !dbg !546
  call void @JudgeCondi(), !dbg !547
  ret i32 0, !dbg !548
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
  store i32 30, i32* @heartbeat, align 4
  store i32 0, i32* @nowayout, align 4
  store i32 0, i32* @tco_lock, align 4
  store i32 0, i32* @tco1_cnt_b4, align 4
  store i8 0, i8* @tco1_rld, align 1
  store i8 0, i8* @tco_expect_close, align 1
  store i64 0, i64* @timer_alive, align 8
  store i8 0, i8* @tco_write_buf, align 1
  store i32 0, i32* @test_global_condition1, align 4
  store i32 0, i32* @test_global_var1, align 4
  store i32 0, i32* @test_global_condition2, align 4
  store i32 0, i32* @test_global_var2, align 4
  store i32 0, i32* @test_global_var3, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @test_global_condition3, align 4
  store i32 0, i32* @cnt4, align 4
  store i32 0, i32* @test_global_condition4, align 4
  store i32 0, i32* @ACPIBASE, align 4
  store i32 0, i32* @tco1_cnt_b0, align 4
  store i32 0, i32* @tco1_cnt_b1, align 4
  store i32 0, i32* @tco1_cnt_b2, align 4
  store i32 0, i32* @tco1_cnt_b3, align 4
  store i32 0, i32* @tco1_cnt_b5, align 4
  store i32 0, i32* @tco1_cnt_b6, align 4
  store i32 0, i32* @tco1_cnt_b7, align 4
  store i32 0, i32* @cnt5, align 4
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
!llvm.module.flags = !{!69, !70, !71}
!llvm.ident = !{!72}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "heartbeat", scope: !2, file: !3, line: 179, type: !8, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "i8xx_tco_2.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AV_NI/i8xx_tco_2")
!4 = !{}
!5 = !{!0, !6, !9, !12, !14, !17, !20, !22, !24, !26, !28, !30, !32, !34, !36, !38, !40, !42, !44, !46, !48, !50, !55, !57, !59, !61, !63, !65, !67}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression())
!7 = distinct !DIGlobalVariable(name: "nowayout", scope: !2, file: !3, line: 187, type: !8, isLocal: false, isDefinition: true)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "ACPIBASE", scope: !2, file: !3, line: 113, type: !11, isLocal: false, isDefinition: true)
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(name: "tco_lock", scope: !2, file: !3, line: 116, type: !8, isLocal: false, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(name: "timer_alive", scope: !2, file: !3, line: 117, type: !16, isLocal: false, isDefinition: true)
!16 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "tco_expect_close", scope: !2, file: !3, line: 118, type: !19, isLocal: false, isDefinition: true)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(name: "tco_write_buf", scope: !2, file: !3, line: 123, type: !19, isLocal: false, isDefinition: true)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(name: "tco1_rld", scope: !2, file: !3, line: 126, type: !19, isLocal: false, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "tco1_cnt_b0", scope: !2, file: !3, line: 168, type: !8, isLocal: false, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(name: "tco1_cnt_b1", scope: !2, file: !3, line: 169, type: !8, isLocal: false, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(name: "tco1_cnt_b2", scope: !2, file: !3, line: 170, type: !8, isLocal: false, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(name: "tco1_cnt_b3", scope: !2, file: !3, line: 171, type: !8, isLocal: false, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(name: "tco1_cnt_b4", scope: !2, file: !3, line: 172, type: !8, isLocal: false, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "tco1_cnt_b5", scope: !2, file: !3, line: 173, type: !8, isLocal: false, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "tco1_cnt_b6", scope: !2, file: !3, line: 174, type: !8, isLocal: false, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "tco1_cnt_b7", scope: !2, file: !3, line: 175, type: !8, isLocal: false, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 730, type: !8, isLocal: false, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 730, type: !8, isLocal: false, isDefinition: true)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 730, type: !8, isLocal: false, isDefinition: true)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(name: "cnt4", scope: !2, file: !3, line: 730, type: !8, isLocal: false, isDefinition: true)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(name: "cnt5", scope: !2, file: !3, line: 730, type: !8, isLocal: false, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(name: "test_global_array", scope: !2, file: !3, line: 731, type: !52, isLocal: false, isDefinition: true)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 320000, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 10000)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "test_global_var1", scope: !2, file: !3, line: 732, type: !8, isLocal: false, isDefinition: true)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(name: "test_global_var2", scope: !2, file: !3, line: 733, type: !8, isLocal: false, isDefinition: true)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(name: "test_global_var3", scope: !2, file: !3, line: 734, type: !8, isLocal: false, isDefinition: true)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "test_global_condition1", scope: !2, file: !3, line: 735, type: !8, isLocal: false, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(name: "test_global_condition2", scope: !2, file: !3, line: 736, type: !8, isLocal: false, isDefinition: true)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(name: "test_global_condition3", scope: !2, file: !3, line: 737, type: !8, isLocal: false, isDefinition: true)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "test_global_condition4", scope: !2, file: !3, line: 738, type: !8, isLocal: false, isDefinition: true)
!69 = !{i32 7, !"Dwarf Version", i32 4}
!70 = !{i32 2, !"Debug Info Version", i32 3}
!71 = !{i32 1, !"wchar_size", i32 4}
!72 = !{!"clang version 12.0.1"}
!73 = distinct !DISubprogram(name: "spin_lock", scope: !3, file: !3, line: 139, type: !74, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!74 = !DISubroutineType(types: !75)
!75 = !{null, !8}
!76 = !DILocalVariable(name: "l", arg: 1, scope: !73, file: !3, line: 139, type: !8)
!77 = !DILocation(line: 139, column: 20, scope: !73)
!78 = !DILocation(line: 140, column: 3, scope: !73)
!79 = !DILocation(line: 141, column: 5, scope: !80)
!80 = distinct !DILexicalBlock(scope: !73, file: !3, line: 140, column: 6)
!81 = !DILocation(line: 141, column: 11, scope: !80)
!82 = distinct !{!82, !79, !83, !84}
!83 = !DILocation(line: 143, column: 5, scope: !80)
!84 = !{!"llvm.loop.mustprogress"}
!85 = !DILocation(line: 144, column: 3, scope: !80)
!86 = !DILocation(line: 145, column: 1, scope: !73)
!87 = distinct !DISubprogram(name: "spin_unlock", scope: !3, file: !3, line: 146, type: !74, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!88 = !DILocalVariable(name: "l", arg: 1, scope: !87, file: !3, line: 146, type: !8)
!89 = !DILocation(line: 146, column: 22, scope: !87)
!90 = !DILocation(line: 147, column: 3, scope: !87)
!91 = !DILocation(line: 148, column: 7, scope: !92)
!92 = distinct !DILexicalBlock(scope: !87, file: !3, line: 147, column: 6)
!93 = !DILocation(line: 149, column: 3, scope: !92)
!94 = !DILocation(line: 150, column: 1, scope: !87)
!95 = distinct !DISubprogram(name: "outb", scope: !3, file: !3, line: 152, type: !96, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!96 = !DISubroutineType(types: !97)
!97 = !{null, !8, !8}
!98 = !DILocalVariable(name: "v", arg: 1, scope: !95, file: !3, line: 152, type: !8)
!99 = !DILocation(line: 152, column: 15, scope: !95)
!100 = !DILocalVariable(name: "l", arg: 2, scope: !95, file: !3, line: 152, type: !8)
!101 = !DILocation(line: 152, column: 22, scope: !95)
!102 = !DILocation(line: 153, column: 3, scope: !95)
!103 = !DILocation(line: 154, column: 9, scope: !104)
!104 = distinct !DILexicalBlock(scope: !95, file: !3, line: 153, column: 6)
!105 = !DILocation(line: 154, column: 7, scope: !104)
!106 = !DILocation(line: 155, column: 3, scope: !104)
!107 = !DILocation(line: 156, column: 1, scope: !95)
!108 = distinct !DISubprogram(name: "clear_bit", scope: !3, file: !3, line: 162, type: !96, scopeLine: 162, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!109 = !DILocalVariable(name: "unused", arg: 1, scope: !108, file: !3, line: 162, type: !8)
!110 = !DILocation(line: 162, column: 20, scope: !108)
!111 = !DILocalVariable(name: "v", arg: 2, scope: !108, file: !3, line: 162, type: !8)
!112 = !DILocation(line: 162, column: 32, scope: !108)
!113 = !DILocation(line: 163, column: 3, scope: !108)
!114 = !DILocation(line: 164, column: 7, scope: !115)
!115 = distinct !DILexicalBlock(scope: !108, file: !3, line: 163, column: 6)
!116 = !DILocation(line: 165, column: 3, scope: !115)
!117 = !DILocation(line: 166, column: 1, scope: !108)
!118 = distinct !DISubprogram(name: "seconds_to_ticks", scope: !3, file: !3, line: 194, type: !119, scopeLine: 195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!119 = !DISubroutineType(types: !120)
!120 = !{!121, !8}
!121 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!122 = !DILocalVariable(name: "seconds", arg: 1, scope: !118, file: !3, line: 194, type: !8)
!123 = !DILocation(line: 194, column: 36, scope: !118)
!124 = !DILocation(line: 198, column: 10, scope: !118)
!125 = !DILocation(line: 198, column: 18, scope: !118)
!126 = !DILocation(line: 198, column: 24, scope: !118)
!127 = !DILocation(line: 198, column: 9, scope: !118)
!128 = !DILocation(line: 198, column: 2, scope: !118)
!129 = distinct !DISubprogram(name: "tco_timer_stop", scope: !3, file: !3, line: 254, type: !130, scopeLine: 254, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!130 = !DISubroutineType(types: !131)
!131 = !{null}
!132 = !DILocation(line: 255, column: 3, scope: !129)
!133 = !DILocalVariable(name: "val", scope: !134, file: !3, line: 256, type: !121)
!134 = distinct !DILexicalBlock(scope: !129, file: !3, line: 255, column: 6)
!135 = !DILocation(line: 256, column: 19, scope: !134)
!136 = !DILocalVariable(name: "val1", scope: !134, file: !3, line: 256, type: !121)
!137 = !DILocation(line: 256, column: 24, scope: !134)
!138 = !DILocation(line: 257, column: 15, scope: !134)
!139 = !DILocation(line: 257, column: 5, scope: !134)
!140 = !DILocation(line: 259, column: 23, scope: !134)
!141 = !DILocation(line: 259, column: 9, scope: !134)
!142 = !DILocation(line: 260, column: 17, scope: !134)
!143 = !DILocation(line: 260, column: 5, scope: !134)
!144 = !DILocation(line: 261, column: 3, scope: !134)
!145 = !DILocation(line: 262, column: 1, scope: !129)
!146 = distinct !DISubprogram(name: "tco_timer_keepalive", scope: !3, file: !3, line: 274, type: !130, scopeLine: 274, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!147 = !DILocation(line: 275, column: 3, scope: !146)
!148 = !DILocation(line: 278, column: 16, scope: !149)
!149 = distinct !DILexicalBlock(scope: !146, file: !3, line: 275, column: 6)
!150 = !DILocation(line: 278, column: 5, scope: !149)
!151 = !DILocation(line: 280, column: 3, scope: !149)
!152 = !DILocation(line: 281, column: 1, scope: !146)
!153 = distinct !DISubprogram(name: "tco_timer_set_heartbeat", scope: !3, file: !3, line: 282, type: !154, scopeLine: 283, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!154 = !DISubroutineType(types: !155)
!155 = !{!8, !8}
!156 = !DILocalVariable(name: "t", arg: 1, scope: !153, file: !3, line: 282, type: !8)
!157 = !DILocation(line: 282, column: 33, scope: !153)
!158 = !DILocalVariable(name: "val", scope: !153, file: !3, line: 284, type: !121)
!159 = !DILocation(line: 284, column: 16, scope: !153)
!160 = !DILocalVariable(name: "tmrval", scope: !153, file: !3, line: 285, type: !121)
!161 = !DILocation(line: 285, column: 16, scope: !153)
!162 = !DILocation(line: 287, column: 28, scope: !153)
!163 = !DILocation(line: 287, column: 11, scope: !153)
!164 = !DILocation(line: 287, column: 9, scope: !153)
!165 = !DILocation(line: 290, column: 6, scope: !166)
!166 = distinct !DILexicalBlock(scope: !153, file: !3, line: 290, column: 6)
!167 = !DILocation(line: 290, column: 13, scope: !166)
!168 = !DILocation(line: 290, column: 20, scope: !166)
!169 = !DILocation(line: 290, column: 23, scope: !166)
!170 = !DILocation(line: 290, column: 30, scope: !166)
!171 = !DILocation(line: 290, column: 6, scope: !153)
!172 = !DILocation(line: 291, column: 3, scope: !166)
!173 = !DILocation(line: 294, column: 12, scope: !153)
!174 = !DILocation(line: 294, column: 2, scope: !153)
!175 = !DILocation(line: 295, column: 6, scope: !153)
!176 = !DILocation(line: 296, column: 6, scope: !153)
!177 = !DILocation(line: 297, column: 9, scope: !153)
!178 = !DILocation(line: 297, column: 6, scope: !153)
!179 = !DILocation(line: 300, column: 6, scope: !153)
!180 = !DILocation(line: 301, column: 14, scope: !153)
!181 = !DILocation(line: 301, column: 2, scope: !153)
!182 = !DILocation(line: 303, column: 7, scope: !183)
!183 = distinct !DILexicalBlock(scope: !153, file: !3, line: 303, column: 6)
!184 = !DILocation(line: 303, column: 11, scope: !183)
!185 = !DILocation(line: 303, column: 22, scope: !183)
!186 = !DILocation(line: 303, column: 19, scope: !183)
!187 = !DILocation(line: 303, column: 6, scope: !153)
!188 = !DILocation(line: 304, column: 3, scope: !183)
!189 = !DILocation(line: 306, column: 14, scope: !153)
!190 = !DILocation(line: 306, column: 12, scope: !153)
!191 = !DILocation(line: 307, column: 2, scope: !153)
!192 = !DILocation(line: 308, column: 1, scope: !153)
!193 = distinct !DISubprogram(name: "i8xx_tco_release", scope: !3, file: !3, line: 366, type: !130, scopeLine: 366, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!194 = !DILocation(line: 367, column: 3, scope: !193)
!195 = !DILocation(line: 371, column: 9, scope: !196)
!196 = distinct !DILexicalBlock(scope: !197, file: !3, line: 371, column: 9)
!197 = distinct !DILexicalBlock(scope: !193, file: !3, line: 367, column: 6)
!198 = !DILocation(line: 371, column: 26, scope: !196)
!199 = !DILocation(line: 371, column: 9, scope: !197)
!200 = !DILocation(line: 373, column: 5, scope: !201)
!201 = distinct !DILexicalBlock(scope: !196, file: !3, line: 371, column: 33)
!202 = !DILocation(line: 377, column: 18, scope: !197)
!203 = !DILocation(line: 377, column: 5, scope: !197)
!204 = !DILocation(line: 378, column: 22, scope: !197)
!205 = !DILocation(line: 379, column: 3, scope: !197)
!206 = !DILocation(line: 380, column: 1, scope: !193)
!207 = distinct !DISubprogram(name: "i8xx_tco_write", scope: !3, file: !3, line: 419, type: !74, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!208 = !DILocalVariable(name: "len", arg: 1, scope: !207, file: !3, line: 419, type: !8)
!209 = !DILocation(line: 419, column: 25, scope: !207)
!210 = !DILocation(line: 420, column: 3, scope: !207)
!211 = !DILocation(line: 421, column: 8, scope: !212)
!212 = distinct !DILexicalBlock(scope: !213, file: !3, line: 421, column: 8)
!213 = distinct !DILexicalBlock(scope: !207, file: !3, line: 420, column: 6)
!214 = !DILocation(line: 421, column: 8, scope: !213)
!215 = !DILocation(line: 422, column: 12, scope: !216)
!216 = distinct !DILexicalBlock(scope: !217, file: !3, line: 422, column: 11)
!217 = distinct !DILexicalBlock(scope: !212, file: !3, line: 421, column: 13)
!218 = !DILocation(line: 422, column: 11, scope: !217)
!219 = !DILocation(line: 425, column: 26, scope: !220)
!220 = distinct !DILexicalBlock(scope: !216, file: !3, line: 422, column: 22)
!221 = !DILocation(line: 427, column: 13, scope: !222)
!222 = distinct !DILexicalBlock(scope: !220, file: !3, line: 427, column: 13)
!223 = !DILocation(line: 427, column: 27, scope: !222)
!224 = !DILocation(line: 427, column: 13, scope: !220)
!225 = !DILocation(line: 428, column: 28, scope: !226)
!226 = distinct !DILexicalBlock(scope: !222, file: !3, line: 427, column: 35)
!227 = !DILocation(line: 429, column: 9, scope: !226)
!228 = !DILocation(line: 430, column: 7, scope: !220)
!229 = !DILocation(line: 431, column: 5, scope: !217)
!230 = !DILocation(line: 432, column: 6, scope: !213)
!231 = !DILocation(line: 433, column: 3, scope: !213)
!232 = !DILocation(line: 435, column: 1, scope: !207)
!233 = distinct !DISubprogram(name: "JudgeCondi", scope: !3, file: !3, line: 742, type: !130, scopeLine: 742, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!234 = !DILocalVariable(name: "reader1", scope: !233, file: !3, line: 743, type: !8)
!235 = !DILocation(line: 743, column: 7, scope: !233)
!236 = !DILocalVariable(name: "reader2", scope: !233, file: !3, line: 743, type: !8)
!237 = !DILocation(line: 743, column: 16, scope: !233)
!238 = !DILocalVariable(name: "reader3", scope: !233, file: !3, line: 744, type: !8)
!239 = !DILocation(line: 744, column: 7, scope: !233)
!240 = !DILocalVariable(name: "reader4", scope: !233, file: !3, line: 744, type: !8)
!241 = !DILocation(line: 744, column: 16, scope: !233)
!242 = !DILocation(line: 746, column: 7, scope: !243)
!243 = distinct !DILexicalBlock(scope: !233, file: !3, line: 746, column: 7)
!244 = !DILocation(line: 746, column: 30, scope: !243)
!245 = !DILocation(line: 746, column: 7, scope: !233)
!246 = !DILocation(line: 746, column: 46, scope: !243)
!247 = !DILocation(line: 746, column: 44, scope: !243)
!248 = !DILocation(line: 746, column: 36, scope: !243)
!249 = !DILocation(line: 747, column: 7, scope: !250)
!250 = distinct !DILexicalBlock(scope: !233, file: !3, line: 747, column: 7)
!251 = !DILocation(line: 747, column: 30, scope: !250)
!252 = !DILocation(line: 747, column: 7, scope: !233)
!253 = !DILocation(line: 747, column: 46, scope: !250)
!254 = !DILocation(line: 747, column: 44, scope: !250)
!255 = !DILocation(line: 747, column: 36, scope: !250)
!256 = !DILocation(line: 749, column: 13, scope: !233)
!257 = !DILocation(line: 749, column: 11, scope: !233)
!258 = !DILocation(line: 750, column: 13, scope: !233)
!259 = !DILocation(line: 750, column: 11, scope: !233)
!260 = !DILocation(line: 751, column: 1, scope: !233)
!261 = distinct !DISubprogram(name: "closer1", scope: !3, file: !3, line: 753, type: !130, scopeLine: 753, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!262 = !DILocation(line: 755, column: 23, scope: !261)
!263 = !DILocation(line: 421, column: 8, scope: !212, inlinedAt: !264)
!264 = distinct !DILocation(line: 756, column: 9, scope: !261)
!265 = !DILocation(line: 421, column: 8, scope: !213, inlinedAt: !264)
!266 = !DILocation(line: 422, column: 12, scope: !216, inlinedAt: !264)
!267 = !DILocation(line: 422, column: 11, scope: !217, inlinedAt: !264)
!268 = !DILocation(line: 425, column: 26, scope: !220, inlinedAt: !264)
!269 = !DILocation(line: 427, column: 13, scope: !222, inlinedAt: !264)
!270 = !DILocation(line: 427, column: 27, scope: !222, inlinedAt: !264)
!271 = !DILocation(line: 427, column: 13, scope: !220, inlinedAt: !264)
!272 = !DILocation(line: 428, column: 28, scope: !226, inlinedAt: !264)
!273 = !DILocation(line: 429, column: 9, scope: !226, inlinedAt: !264)
!274 = !DILocation(line: 430, column: 7, scope: !220, inlinedAt: !264)
!275 = !DILocation(line: 431, column: 5, scope: !217, inlinedAt: !264)
!276 = !DILocation(line: 278, column: 16, scope: !149, inlinedAt: !277)
!277 = distinct !DILocation(line: 432, column: 6, scope: !213, inlinedAt: !264)
!278 = !DILocation(line: 154, column: 9, scope: !104, inlinedAt: !279)
!279 = distinct !DILocation(line: 278, column: 5, scope: !149, inlinedAt: !277)
!280 = !DILocation(line: 154, column: 7, scope: !104, inlinedAt: !279)
!281 = !DILocation(line: 156, column: 1, scope: !95, inlinedAt: !279)
!282 = !DILocation(line: 435, column: 1, scope: !207, inlinedAt: !264)
!283 = !DILocation(line: 757, column: 26, scope: !261)
!284 = !DILocation(line: 758, column: 7, scope: !285)
!285 = distinct !DILexicalBlock(scope: !261, file: !3, line: 758, column: 7)
!286 = !DILocation(line: 758, column: 24, scope: !285)
!287 = !DILocation(line: 758, column: 7, scope: !261)
!288 = !DILocation(line: 759, column: 19, scope: !289)
!289 = distinct !DILexicalBlock(scope: !285, file: !3, line: 758, column: 30)
!290 = !DILocation(line: 760, column: 4, scope: !289)
!291 = !DILocation(line: 762, column: 13, scope: !261)
!292 = !DILocation(line: 764, column: 1, scope: !261)
!293 = distinct !DISubprogram(name: "closer2", scope: !3, file: !3, line: 766, type: !130, scopeLine: 766, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!294 = !DILocation(line: 768, column: 23, scope: !293)
!295 = !DILocation(line: 421, column: 8, scope: !212, inlinedAt: !296)
!296 = distinct !DILocation(line: 769, column: 9, scope: !293)
!297 = !DILocation(line: 421, column: 8, scope: !213, inlinedAt: !296)
!298 = !DILocation(line: 422, column: 12, scope: !216, inlinedAt: !296)
!299 = !DILocation(line: 422, column: 11, scope: !217, inlinedAt: !296)
!300 = !DILocation(line: 425, column: 26, scope: !220, inlinedAt: !296)
!301 = !DILocation(line: 427, column: 13, scope: !222, inlinedAt: !296)
!302 = !DILocation(line: 427, column: 27, scope: !222, inlinedAt: !296)
!303 = !DILocation(line: 427, column: 13, scope: !220, inlinedAt: !296)
!304 = !DILocation(line: 428, column: 28, scope: !226, inlinedAt: !296)
!305 = !DILocation(line: 429, column: 9, scope: !226, inlinedAt: !296)
!306 = !DILocation(line: 430, column: 7, scope: !220, inlinedAt: !296)
!307 = !DILocation(line: 431, column: 5, scope: !217, inlinedAt: !296)
!308 = !DILocation(line: 278, column: 16, scope: !149, inlinedAt: !309)
!309 = distinct !DILocation(line: 432, column: 6, scope: !213, inlinedAt: !296)
!310 = !DILocation(line: 154, column: 9, scope: !104, inlinedAt: !311)
!311 = distinct !DILocation(line: 278, column: 5, scope: !149, inlinedAt: !309)
!312 = !DILocation(line: 154, column: 7, scope: !104, inlinedAt: !311)
!313 = !DILocation(line: 156, column: 1, scope: !95, inlinedAt: !311)
!314 = !DILocation(line: 435, column: 1, scope: !207, inlinedAt: !296)
!315 = !DILocation(line: 770, column: 26, scope: !293)
!316 = !DILocation(line: 371, column: 9, scope: !196, inlinedAt: !317)
!317 = distinct !DILocation(line: 771, column: 9, scope: !293)
!318 = !DILocation(line: 371, column: 26, scope: !196, inlinedAt: !317)
!319 = !DILocation(line: 371, column: 9, scope: !197, inlinedAt: !317)
!320 = !DILocation(line: 373, column: 5, scope: !201, inlinedAt: !317)
!321 = !DILocation(line: 377, column: 18, scope: !197, inlinedAt: !317)
!322 = !DILocation(line: 164, column: 7, scope: !115, inlinedAt: !323)
!323 = distinct !DILocation(line: 377, column: 5, scope: !197, inlinedAt: !317)
!324 = !DILocation(line: 166, column: 1, scope: !108, inlinedAt: !323)
!325 = !DILocation(line: 378, column: 22, scope: !197, inlinedAt: !317)
!326 = !DILocation(line: 772, column: 13, scope: !293)
!327 = !DILocation(line: 773, column: 21, scope: !293)
!328 = !DILocation(line: 775, column: 1, scope: !293)
!329 = distinct !DISubprogram(name: "writer1", scope: !3, file: !3, line: 777, type: !130, scopeLine: 777, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!330 = !DILocation(line: 421, column: 8, scope: !212, inlinedAt: !331)
!331 = distinct !DILocation(line: 779, column: 9, scope: !329)
!332 = !DILocation(line: 421, column: 8, scope: !213, inlinedAt: !331)
!333 = !DILocation(line: 422, column: 12, scope: !216, inlinedAt: !331)
!334 = !DILocation(line: 422, column: 11, scope: !217, inlinedAt: !331)
!335 = !DILocation(line: 425, column: 26, scope: !220, inlinedAt: !331)
!336 = !DILocation(line: 427, column: 13, scope: !222, inlinedAt: !331)
!337 = !DILocation(line: 427, column: 27, scope: !222, inlinedAt: !331)
!338 = !DILocation(line: 427, column: 13, scope: !220, inlinedAt: !331)
!339 = !DILocation(line: 428, column: 28, scope: !226, inlinedAt: !331)
!340 = !DILocation(line: 429, column: 9, scope: !226, inlinedAt: !331)
!341 = !DILocation(line: 430, column: 7, scope: !220, inlinedAt: !331)
!342 = !DILocation(line: 431, column: 5, scope: !217, inlinedAt: !331)
!343 = !DILocation(line: 278, column: 16, scope: !149, inlinedAt: !344)
!344 = distinct !DILocation(line: 432, column: 6, scope: !213, inlinedAt: !331)
!345 = !DILocation(line: 154, column: 9, scope: !104, inlinedAt: !346)
!346 = distinct !DILocation(line: 278, column: 5, scope: !149, inlinedAt: !344)
!347 = !DILocation(line: 154, column: 7, scope: !104, inlinedAt: !346)
!348 = !DILocation(line: 156, column: 1, scope: !95, inlinedAt: !346)
!349 = !DILocation(line: 435, column: 1, scope: !207, inlinedAt: !331)
!350 = !DILocation(line: 780, column: 13, scope: !329)
!351 = !DILocation(line: 781, column: 27, scope: !329)
!352 = !DILocation(line: 783, column: 1, scope: !329)
!353 = distinct !DISubprogram(name: "writer2", scope: !3, file: !3, line: 785, type: !130, scopeLine: 785, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!354 = !DILocation(line: 421, column: 8, scope: !212, inlinedAt: !355)
!355 = distinct !DILocation(line: 787, column: 9, scope: !353)
!356 = !DILocation(line: 421, column: 8, scope: !213, inlinedAt: !355)
!357 = !DILocation(line: 422, column: 12, scope: !216, inlinedAt: !355)
!358 = !DILocation(line: 422, column: 11, scope: !217, inlinedAt: !355)
!359 = !DILocation(line: 425, column: 26, scope: !220, inlinedAt: !355)
!360 = !DILocation(line: 427, column: 13, scope: !222, inlinedAt: !355)
!361 = !DILocation(line: 427, column: 27, scope: !222, inlinedAt: !355)
!362 = !DILocation(line: 427, column: 13, scope: !220, inlinedAt: !355)
!363 = !DILocation(line: 428, column: 28, scope: !226, inlinedAt: !355)
!364 = !DILocation(line: 429, column: 9, scope: !226, inlinedAt: !355)
!365 = !DILocation(line: 430, column: 7, scope: !220, inlinedAt: !355)
!366 = !DILocation(line: 431, column: 5, scope: !217, inlinedAt: !355)
!367 = !DILocation(line: 278, column: 16, scope: !149, inlinedAt: !368)
!368 = distinct !DILocation(line: 432, column: 6, scope: !213, inlinedAt: !355)
!369 = !DILocation(line: 154, column: 9, scope: !104, inlinedAt: !370)
!370 = distinct !DILocation(line: 278, column: 5, scope: !149, inlinedAt: !368)
!371 = !DILocation(line: 154, column: 7, scope: !104, inlinedAt: !370)
!372 = !DILocation(line: 156, column: 1, scope: !95, inlinedAt: !370)
!373 = !DILocation(line: 435, column: 1, scope: !207, inlinedAt: !355)
!374 = !DILocation(line: 788, column: 13, scope: !353)
!375 = !DILocation(line: 789, column: 7, scope: !376)
!376 = distinct !DILexicalBlock(scope: !353, file: !3, line: 789, column: 7)
!377 = !DILocation(line: 789, column: 30, scope: !376)
!378 = !DILocation(line: 789, column: 7, scope: !353)
!379 = !DILocation(line: 789, column: 53, scope: !376)
!380 = !DILocation(line: 789, column: 36, scope: !376)
!381 = !DILocation(line: 791, column: 1, scope: !353)
!382 = distinct !DISubprogram(name: "writer3", scope: !3, file: !3, line: 793, type: !383, scopeLine: 793, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!383 = !DISubroutineType(types: !384)
!384 = !{!385, !385}
!385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!386 = !DILocalVariable(name: "unused", arg: 1, scope: !382, file: !3, line: 793, type: !385)
!387 = !DILocation(line: 793, column: 21, scope: !382)
!388 = !DILocation(line: 794, column: 5, scope: !382)
!389 = !DILocation(line: 795, column: 9, scope: !390)
!390 = distinct !DILexicalBlock(scope: !382, file: !3, line: 794, column: 14)
!391 = distinct !{!391, !388, !392}
!392 = !DILocation(line: 796, column: 5, scope: !382)
!393 = distinct !DISubprogram(name: "writer4", scope: !3, file: !3, line: 800, type: !383, scopeLine: 800, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!394 = !DILocalVariable(name: "unused", arg: 1, scope: !393, file: !3, line: 800, type: !385)
!395 = !DILocation(line: 800, column: 21, scope: !393)
!396 = !DILocation(line: 801, column: 5, scope: !393)
!397 = !DILocation(line: 802, column: 9, scope: !398)
!398 = distinct !DILexicalBlock(scope: !393, file: !3, line: 801, column: 14)
!399 = distinct !{!399, !396, !400}
!400 = !DILocation(line: 803, column: 5, scope: !393)
!401 = distinct !DISubprogram(name: "writer5", scope: !3, file: !3, line: 807, type: !383, scopeLine: 807, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!402 = !DILocalVariable(name: "unused", arg: 1, scope: !401, file: !3, line: 807, type: !385)
!403 = !DILocation(line: 807, column: 21, scope: !401)
!404 = !DILocation(line: 808, column: 3, scope: !401)
!405 = !DILocation(line: 809, column: 3, scope: !401)
!406 = distinct !DISubprogram(name: "writer6", scope: !3, file: !3, line: 812, type: !383, scopeLine: 812, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!407 = !DILocalVariable(name: "unused", arg: 1, scope: !406, file: !3, line: 812, type: !385)
!408 = !DILocation(line: 812, column: 21, scope: !406)
!409 = !DILocation(line: 813, column: 3, scope: !406)
!410 = !DILocation(line: 814, column: 3, scope: !406)
!411 = distinct !DISubprogram(name: "writer7", scope: !3, file: !3, line: 817, type: !383, scopeLine: 817, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!412 = !DILocalVariable(name: "unused", arg: 1, scope: !411, file: !3, line: 817, type: !385)
!413 = !DILocation(line: 817, column: 21, scope: !411)
!414 = !DILocation(line: 818, column: 3, scope: !411)
!415 = !DILocation(line: 819, column: 3, scope: !411)
!416 = distinct !DISubprogram(name: "writer8", scope: !3, file: !3, line: 822, type: !383, scopeLine: 822, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!417 = !DILocalVariable(name: "unused", arg: 1, scope: !416, file: !3, line: 822, type: !385)
!418 = !DILocation(line: 822, column: 21, scope: !416)
!419 = !DILocation(line: 823, column: 3, scope: !416)
!420 = !DILocation(line: 824, column: 3, scope: !416)
!421 = distinct !DISubprogram(name: "writer9", scope: !3, file: !3, line: 827, type: !383, scopeLine: 827, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!422 = !DILocalVariable(name: "unused", arg: 1, scope: !421, file: !3, line: 827, type: !385)
!423 = !DILocation(line: 827, column: 21, scope: !421)
!424 = !DILocation(line: 828, column: 3, scope: !421)
!425 = !DILocation(line: 829, column: 3, scope: !421)
!426 = distinct !DISubprogram(name: "writer10", scope: !3, file: !3, line: 832, type: !383, scopeLine: 832, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!427 = !DILocalVariable(name: "unused", arg: 1, scope: !426, file: !3, line: 832, type: !385)
!428 = !DILocation(line: 832, column: 22, scope: !426)
!429 = !DILocation(line: 833, column: 3, scope: !426)
!430 = !DILocation(line: 834, column: 3, scope: !426)
!431 = distinct !DISubprogram(name: "writer11", scope: !3, file: !3, line: 837, type: !383, scopeLine: 837, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!432 = !DILocalVariable(name: "unused", arg: 1, scope: !431, file: !3, line: 837, type: !385)
!433 = !DILocation(line: 837, column: 22, scope: !431)
!434 = !DILocation(line: 838, column: 3, scope: !431)
!435 = !DILocation(line: 839, column: 3, scope: !431)
!436 = distinct !DISubprogram(name: "writer12", scope: !3, file: !3, line: 842, type: !383, scopeLine: 842, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!437 = !DILocalVariable(name: "unused", arg: 1, scope: !436, file: !3, line: 842, type: !385)
!438 = !DILocation(line: 842, column: 22, scope: !436)
!439 = !DILocation(line: 843, column: 3, scope: !436)
!440 = !DILocation(line: 844, column: 3, scope: !436)
!441 = distinct !DISubprogram(name: "writer13", scope: !3, file: !3, line: 847, type: !383, scopeLine: 847, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!442 = !DILocalVariable(name: "unused", arg: 1, scope: !441, file: !3, line: 847, type: !385)
!443 = !DILocation(line: 847, column: 22, scope: !441)
!444 = !DILocation(line: 848, column: 3, scope: !441)
!445 = !DILocation(line: 849, column: 3, scope: !441)
!446 = distinct !DISubprogram(name: "writer14", scope: !3, file: !3, line: 852, type: !383, scopeLine: 852, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!447 = !DILocalVariable(name: "unused", arg: 1, scope: !446, file: !3, line: 852, type: !385)
!448 = !DILocation(line: 852, column: 22, scope: !446)
!449 = !DILocation(line: 853, column: 3, scope: !446)
!450 = !DILocation(line: 854, column: 3, scope: !446)
!451 = distinct !DISubprogram(name: "writer15", scope: !3, file: !3, line: 857, type: !383, scopeLine: 857, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!452 = !DILocalVariable(name: "unused", arg: 1, scope: !451, file: !3, line: 857, type: !385)
!453 = !DILocation(line: 857, column: 22, scope: !451)
!454 = !DILocation(line: 858, column: 3, scope: !451)
!455 = !DILocation(line: 859, column: 3, scope: !451)
!456 = distinct !DISubprogram(name: "writer16", scope: !3, file: !3, line: 862, type: !383, scopeLine: 862, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!457 = !DILocalVariable(name: "unused", arg: 1, scope: !456, file: !3, line: 862, type: !385)
!458 = !DILocation(line: 862, column: 22, scope: !456)
!459 = !DILocation(line: 863, column: 3, scope: !456)
!460 = !DILocation(line: 864, column: 3, scope: !456)
!461 = distinct !DISubprogram(name: "writer17", scope: !3, file: !3, line: 867, type: !383, scopeLine: 867, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!462 = !DILocalVariable(name: "unused", arg: 1, scope: !461, file: !3, line: 867, type: !385)
!463 = !DILocation(line: 867, column: 22, scope: !461)
!464 = !DILocation(line: 868, column: 3, scope: !461)
!465 = !DILocation(line: 869, column: 3, scope: !461)
!466 = distinct !DISubprogram(name: "writer18", scope: !3, file: !3, line: 872, type: !383, scopeLine: 872, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!467 = !DILocalVariable(name: "unused", arg: 1, scope: !466, file: !3, line: 872, type: !385)
!468 = !DILocation(line: 872, column: 22, scope: !466)
!469 = !DILocation(line: 873, column: 3, scope: !466)
!470 = !DILocation(line: 874, column: 3, scope: !466)
!471 = distinct !DISubprogram(name: "writer19", scope: !3, file: !3, line: 877, type: !383, scopeLine: 877, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!472 = !DILocalVariable(name: "unused", arg: 1, scope: !471, file: !3, line: 877, type: !385)
!473 = !DILocation(line: 877, column: 22, scope: !471)
!474 = !DILocation(line: 878, column: 3, scope: !471)
!475 = !DILocation(line: 879, column: 3, scope: !471)
!476 = distinct !DISubprogram(name: "writer20", scope: !3, file: !3, line: 882, type: !383, scopeLine: 882, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!477 = !DILocalVariable(name: "unused", arg: 1, scope: !476, file: !3, line: 882, type: !385)
!478 = !DILocation(line: 882, column: 22, scope: !476)
!479 = !DILocation(line: 883, column: 3, scope: !476)
!480 = !DILocation(line: 884, column: 3, scope: !476)
!481 = distinct !DISubprogram(name: "writer21", scope: !3, file: !3, line: 887, type: !383, scopeLine: 887, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!482 = !DILocalVariable(name: "unused", arg: 1, scope: !481, file: !3, line: 887, type: !385)
!483 = !DILocation(line: 887, column: 22, scope: !481)
!484 = !DILocation(line: 888, column: 3, scope: !481)
!485 = !DILocation(line: 889, column: 3, scope: !481)
!486 = distinct !DISubprogram(name: "writer22", scope: !3, file: !3, line: 892, type: !383, scopeLine: 892, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!487 = !DILocalVariable(name: "unused", arg: 1, scope: !486, file: !3, line: 892, type: !385)
!488 = !DILocation(line: 892, column: 22, scope: !486)
!489 = !DILocation(line: 893, column: 3, scope: !486)
!490 = !DILocation(line: 894, column: 3, scope: !486)
!491 = distinct !DISubprogram(name: "writer23", scope: !3, file: !3, line: 897, type: !383, scopeLine: 897, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!492 = !DILocalVariable(name: "unused", arg: 1, scope: !491, file: !3, line: 897, type: !385)
!493 = !DILocation(line: 897, column: 22, scope: !491)
!494 = !DILocation(line: 898, column: 3, scope: !491)
!495 = !DILocation(line: 899, column: 3, scope: !491)
!496 = distinct !DISubprogram(name: "writer24", scope: !3, file: !3, line: 902, type: !383, scopeLine: 902, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!497 = !DILocalVariable(name: "unused", arg: 1, scope: !496, file: !3, line: 902, type: !385)
!498 = !DILocation(line: 902, column: 22, scope: !496)
!499 = !DILocation(line: 903, column: 3, scope: !496)
!500 = !DILocation(line: 904, column: 3, scope: !496)
!501 = distinct !DISubprogram(name: "writer25", scope: !3, file: !3, line: 907, type: !383, scopeLine: 907, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!502 = !DILocalVariable(name: "unused", arg: 1, scope: !501, file: !3, line: 907, type: !385)
!503 = !DILocation(line: 907, column: 22, scope: !501)
!504 = !DILocation(line: 908, column: 3, scope: !501)
!505 = !DILocation(line: 909, column: 3, scope: !501)
!506 = distinct !DISubprogram(name: "writer26", scope: !3, file: !3, line: 912, type: !383, scopeLine: 912, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!507 = !DILocalVariable(name: "unused", arg: 1, scope: !506, file: !3, line: 912, type: !385)
!508 = !DILocation(line: 912, column: 22, scope: !506)
!509 = !DILocation(line: 913, column: 3, scope: !506)
!510 = !DILocation(line: 914, column: 3, scope: !506)
!511 = distinct !DISubprogram(name: "writer27", scope: !3, file: !3, line: 917, type: !383, scopeLine: 917, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!512 = !DILocalVariable(name: "unused", arg: 1, scope: !511, file: !3, line: 917, type: !385)
!513 = !DILocation(line: 917, column: 22, scope: !511)
!514 = !DILocation(line: 918, column: 3, scope: !511)
!515 = !DILocation(line: 919, column: 3, scope: !511)
!516 = distinct !DISubprogram(name: "writer28", scope: !3, file: !3, line: 922, type: !383, scopeLine: 922, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!517 = !DILocalVariable(name: "unused", arg: 1, scope: !516, file: !3, line: 922, type: !385)
!518 = !DILocation(line: 922, column: 22, scope: !516)
!519 = !DILocation(line: 923, column: 3, scope: !516)
!520 = !DILocation(line: 924, column: 3, scope: !516)
!521 = distinct !DISubprogram(name: "writer29", scope: !3, file: !3, line: 927, type: !383, scopeLine: 927, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!522 = !DILocalVariable(name: "unused", arg: 1, scope: !521, file: !3, line: 927, type: !385)
!523 = !DILocation(line: 927, column: 22, scope: !521)
!524 = !DILocation(line: 928, column: 3, scope: !521)
!525 = !DILocation(line: 929, column: 3, scope: !521)
!526 = distinct !DISubprogram(name: "writer30", scope: !3, file: !3, line: 932, type: !383, scopeLine: 932, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!527 = !DILocalVariable(name: "unused", arg: 1, scope: !526, file: !3, line: 932, type: !385)
!528 = !DILocation(line: 932, column: 22, scope: !526)
!529 = !DILocation(line: 933, column: 3, scope: !526)
!530 = !DILocation(line: 934, column: 3, scope: !526)
!531 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 936, type: !130, scopeLine: 936, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!532 = !DILocation(line: 937, column: 26, scope: !531)
!533 = !DILocation(line: 938, column: 28, scope: !531)
!534 = !DILocation(line: 939, column: 28, scope: !531)
!535 = !DILocation(line: 940, column: 28, scope: !531)
!536 = !DILocation(line: 941, column: 22, scope: !531)
!537 = !DILocation(line: 942, column: 5, scope: !531)
!538 = !DILocation(line: 943, column: 1, scope: !531)
!539 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 945, type: !540, scopeLine: 945, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!540 = !DISubroutineType(types: !541)
!541 = !{!8}
!542 = !DILocation(line: 947, column: 28, scope: !539)
!543 = !DILocation(line: 948, column: 28, scope: !539)
!544 = !DILocation(line: 949, column: 28, scope: !539)
!545 = !DILocation(line: 950, column: 28, scope: !539)
!546 = !DILocation(line: 951, column: 22, scope: !539)
!547 = !DILocation(line: 952, column: 5, scope: !539)
!548 = !DILocation(line: 954, column: 5, scope: !539)
