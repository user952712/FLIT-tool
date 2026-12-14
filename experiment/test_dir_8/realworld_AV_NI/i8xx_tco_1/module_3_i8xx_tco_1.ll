; ModuleID = 'module_2_i8xx_tco_1.ll'
source_filename = "i8xx_tco_1.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@heartbeat = dso_local global i32 30, align 4, !dbg !0
@nowayout = dso_local global i32 0, align 4, !dbg !6
@tco1_rld = dso_local global i8 0, align 1, !dbg !22
@tco_lock = dso_local global i32 0, align 4, !dbg !12
@timer_alive = dso_local global i64 0, align 8, !dbg !14
@tco_expect_close = dso_local global i8 0, align 1, !dbg !17
@tco_write_buf = dso_local global i8 0, align 1, !dbg !20
@test_global_condition1 = dso_local global i32 0, align 4, !dbg !57
@test_global_var1 = dso_local global i32 0, align 4, !dbg !51
@test_global_condition2 = dso_local global i32 0, align 4, !dbg !59
@test_global_var2 = dso_local global i32 0, align 4, !dbg !53
@cnt1 = dso_local global i32 0, align 4, !dbg !40
@test_global_condition3 = dso_local global i32 0, align 4, !dbg !61
@cnt2 = dso_local global i32 0, align 4, !dbg !42
@test_global_condition4 = dso_local global i32 0, align 4, !dbg !63
@test_global_array = dso_local global [10000 x i32] zeroinitializer, align 16, !dbg !46
@cnt3 = dso_local global i32 0, align 4, !dbg !44
@ACPIBASE = dso_local global i32 0, align 4, !dbg !9
@tco1_cnt_b0 = dso_local global i32 0, align 4, !dbg !24
@tco1_cnt_b1 = dso_local global i32 0, align 4, !dbg !26
@tco1_cnt_b2 = dso_local global i32 0, align 4, !dbg !28
@tco1_cnt_b3 = dso_local global i32 0, align 4, !dbg !30
@tco1_cnt_b4 = dso_local global i32 0, align 4, !dbg !32
@tco1_cnt_b5 = dso_local global i32 0, align 4, !dbg !34
@tco1_cnt_b6 = dso_local global i32 0, align 4, !dbg !36
@tco1_cnt_b7 = dso_local global i32 0, align 4, !dbg !38
@test_global_var3 = dso_local global i32 0, align 4, !dbg !55
@llvm.global_ctors = appending global [1 x { i32, void ()*, i8* }] [{ i32, void ()*, i8* } { i32 0, void ()* @__sym_ctor, i8* null }]
@__thread_func_internal_array = private constant [3 x void ()*] [void ()* @closer1, void ()* @closer2, void ()* @writer1]
@__thread_functions__ = constant void ()** getelementptr inbounds ([3 x void ()*], [3 x void ()*]* @__thread_func_internal_array, i32 0, i32 0)
@__thread_num__ = constant i32 3
@__thread_priorities_internal_array = private constant [3 x i32] [i32 4, i32 2, i32 2]
@__thread_priorities__ = constant i32* getelementptr inbounds ([3 x i32], [3 x i32]* @__thread_priorities_internal_array, i32 0, i32 0)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_lock(i32 %l) #0 !dbg !69 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !72, metadata !DIExpression()), !dbg !73
  br label %do.body, !dbg !74

do.body:                                          ; preds = %entry
  br label %while.cond, !dbg !75

while.cond:                                       ; preds = %while.body, %do.body
  %0 = load i32, i32* %l.addr, align 4, !dbg !77
  %tobool = icmp ne i32 %0, 0, !dbg !75
  br i1 %tobool, label %while.body, label %while.end, !dbg !75

while.body:                                       ; preds = %while.cond
  br label %while.cond, !dbg !75, !llvm.loop !78

while.end:                                        ; preds = %while.cond
  br label %do.end, !dbg !81

do.end:                                           ; preds = %while.end
  ret void, !dbg !82
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @spin_unlock(i32 %l) #0 !dbg !83 {
entry:
  %l.addr = alloca i32, align 4
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !84, metadata !DIExpression()), !dbg !85
  br label %do.body, !dbg !86

do.body:                                          ; preds = %entry
  store i32 0, i32* %l.addr, align 4, !dbg !87
  br label %do.end, !dbg !89

do.end:                                           ; preds = %do.body
  ret void, !dbg !90
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @outb(i32 %v, i32 %l) #0 !dbg !91 {
entry:
  %v.addr = alloca i32, align 4
  %l.addr = alloca i32, align 4
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !94, metadata !DIExpression()), !dbg !95
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !96, metadata !DIExpression()), !dbg !97
  br label %do.body, !dbg !98

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %v.addr, align 4, !dbg !99
  store i32 %0, i32* %l.addr, align 4, !dbg !101
  br label %do.end, !dbg !102

do.end:                                           ; preds = %do.body
  ret void, !dbg !103
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @clear_bit(i32 %unused, i32 %v) #0 !dbg !104 {
entry:
  %unused.addr = alloca i32, align 4
  %v.addr = alloca i32, align 4
  store i32 %unused, i32* %unused.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %unused.addr, metadata !105, metadata !DIExpression()), !dbg !106
  store i32 %v, i32* %v.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %v.addr, metadata !107, metadata !DIExpression()), !dbg !108
  br label %do.body, !dbg !109

do.body:                                          ; preds = %entry
  store i32 0, i32* %v.addr, align 4, !dbg !110
  br label %do.end, !dbg !112

do.end:                                           ; preds = %do.body
  ret void, !dbg !113
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local zeroext i8 @seconds_to_ticks(i32 %seconds) #0 !dbg !114 {
entry:
  %seconds.addr = alloca i32, align 4
  store i32 %seconds, i32* %seconds.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %seconds.addr, metadata !118, metadata !DIExpression()), !dbg !119
  %0 = load i32, i32* %seconds.addr, align 4, !dbg !120
  %mul = mul nsw i32 %0, 10, !dbg !121
  %div = sdiv i32 %mul, 6, !dbg !122
  %conv = trunc i32 %div to i8, !dbg !123
  ret i8 %conv, !dbg !124
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @tco_timer_keepalive() #0 !dbg !125 {
entry:
  br label %do.body, !dbg !128

do.body:                                          ; preds = %entry
  %0 = load i8, i8* @tco1_rld, align 1, !dbg !129
  %conv = sext i8 %0 to i32, !dbg !129
  call void @outb(i32 1, i32 %conv), !dbg !131
  br label %do.end, !dbg !132

do.end:                                           ; preds = %do.body
  ret void, !dbg !133
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @tco_timer_set_heartbeat(i32 %t) #0 !dbg !134 {
entry:
  %retval = alloca i32, align 4
  %t.addr = alloca i32, align 4
  %val = alloca i8, align 1
  %tmrval = alloca i8, align 1
  store i32 %t, i32* %t.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %t.addr, metadata !137, metadata !DIExpression()), !dbg !138
  call void @llvm.dbg.declare(metadata i8* %val, metadata !139, metadata !DIExpression()), !dbg !140
  call void @llvm.dbg.declare(metadata i8* %tmrval, metadata !141, metadata !DIExpression()), !dbg !142
  %0 = load i32, i32* %t.addr, align 4, !dbg !143
  %call = call zeroext i8 @seconds_to_ticks(i32 %0), !dbg !144
  store i8 %call, i8* %tmrval, align 1, !dbg !145
  %1 = load i8, i8* %tmrval, align 1, !dbg !146
  %conv = zext i8 %1 to i32, !dbg !146
  %cmp = icmp sgt i32 %conv, 63, !dbg !148
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !149

lor.lhs.false:                                    ; preds = %entry
  %2 = load i8, i8* %tmrval, align 1, !dbg !150
  %conv2 = zext i8 %2 to i32, !dbg !150
  %cmp3 = icmp slt i32 %conv2, 4, !dbg !151
  br i1 %cmp3, label %if.then, label %if.end, !dbg !152

if.then:                                          ; preds = %lor.lhs.false, %entry
  store i32 0, i32* %retval, align 4, !dbg !153
  br label %return, !dbg !153

if.end:                                           ; preds = %lor.lhs.false
  %3 = load i32, i32* @tco_lock, align 4, !dbg !154
  call void @spin_lock(i32 %3), !dbg !155
  store i8 0, i8* %val, align 1, !dbg !156
  %4 = load i8, i8* %val, align 1, !dbg !157
  %conv5 = zext i8 %4 to i32, !dbg !157
  %and = and i32 %conv5, 192, !dbg !157
  %conv6 = trunc i32 %and to i8, !dbg !157
  store i8 %conv6, i8* %val, align 1, !dbg !157
  %5 = load i8, i8* %tmrval, align 1, !dbg !158
  %conv7 = zext i8 %5 to i32, !dbg !158
  %6 = load i8, i8* %val, align 1, !dbg !159
  %conv8 = zext i8 %6 to i32, !dbg !159
  %or = or i32 %conv8, %conv7, !dbg !159
  %conv9 = trunc i32 %or to i8, !dbg !159
  store i8 %conv9, i8* %val, align 1, !dbg !159
  store i8 0, i8* %val, align 1, !dbg !160
  %7 = load i32, i32* @tco_lock, align 4, !dbg !161
  call void @spin_unlock(i32 %7), !dbg !162
  %8 = load i8, i8* %val, align 1, !dbg !163
  %conv10 = zext i8 %8 to i32, !dbg !163
  %and11 = and i32 %conv10, 63, !dbg !165
  %9 = load i8, i8* %tmrval, align 1, !dbg !166
  %conv12 = zext i8 %9 to i32, !dbg !166
  %cmp13 = icmp ne i32 %and11, %conv12, !dbg !167
  br i1 %cmp13, label %if.then15, label %if.end16, !dbg !168

if.then15:                                        ; preds = %if.end
  store i32 0, i32* %retval, align 4, !dbg !169
  br label %return, !dbg !169

if.end16:                                         ; preds = %if.end
  %10 = load i32, i32* %t.addr, align 4, !dbg !170
  store i32 %10, i32* @heartbeat, align 4, !dbg !171
  store i32 0, i32* %retval, align 4, !dbg !172
  br label %return, !dbg !172

return:                                           ; preds = %if.end16, %if.then15, %if.then
  %11 = load i32, i32* %retval, align 4, !dbg !173
  ret i32 %11, !dbg !173
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @i8xx_tco_release() #0 !dbg !174 {
entry:
  br label %do.body, !dbg !175

do.body:                                          ; preds = %entry
  %0 = load i64, i64* @timer_alive, align 8, !dbg !176
  %conv = trunc i64 %0 to i32, !dbg !176
  call void @clear_bit(i32 0, i32 %conv), !dbg !178
  store i8 0, i8* @tco_expect_close, align 1, !dbg !179
  br label %do.end, !dbg !180

do.end:                                           ; preds = %do.body
  ret void, !dbg !181
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @i8xx_tco_write(i32 %len) #0 !dbg !182 {
entry:
  %len.addr = alloca i32, align 4
  store i32 %len, i32* %len.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %len.addr, metadata !183, metadata !DIExpression()), !dbg !184
  br label %do.body, !dbg !185

do.body:                                          ; preds = %entry
  %0 = load i32, i32* %len.addr, align 4, !dbg !186
  %tobool = icmp ne i32 %0, 0, !dbg !186
  br i1 %tobool, label %if.then, label %if.end6, !dbg !189

if.then:                                          ; preds = %do.body
  %1 = load i32, i32* @nowayout, align 4, !dbg !190
  %tobool1 = icmp ne i32 %1, 0, !dbg !190
  br i1 %tobool1, label %if.end5, label %if.then2, !dbg !193

if.then2:                                         ; preds = %if.then
  store i8 0, i8* @tco_expect_close, align 1, !dbg !194
  %2 = load i8, i8* @tco_write_buf, align 1, !dbg !196
  %conv = sext i8 %2 to i32, !dbg !196
  %cmp = icmp eq i32 %conv, 86, !dbg !198
  br i1 %cmp, label %if.then4, label %if.end, !dbg !199

if.then4:                                         ; preds = %if.then2
  store i8 42, i8* @tco_expect_close, align 1, !dbg !200
  br label %if.end, !dbg !202

if.end:                                           ; preds = %if.then4, %if.then2
  br label %if.end5, !dbg !203

if.end5:                                          ; preds = %if.end, %if.then
  br label %if.end6, !dbg !204

if.end6:                                          ; preds = %if.end5, %do.body
  call void @tco_timer_keepalive(), !dbg !205
  br label %do.end, !dbg !206

do.end:                                           ; preds = %if.end6
  ret void, !dbg !207
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @JudgeCondi() #0 !dbg !208 {
entry:
  %reader1 = alloca i32, align 4
  %reader2 = alloca i32, align 4
  %reader3 = alloca i32, align 4
  %reader4 = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %reader1, metadata !209, metadata !DIExpression()), !dbg !210
  call void @llvm.dbg.declare(metadata i32* %reader2, metadata !211, metadata !DIExpression()), !dbg !212
  call void @llvm.dbg.declare(metadata i32* %reader3, metadata !213, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.declare(metadata i32* %reader4, metadata !215, metadata !DIExpression()), !dbg !216
  %0 = load i32, i32* @test_global_condition1, align 4, !dbg !217
  %cmp = icmp eq i32 %0, 1, !dbg !219
  br i1 %cmp, label %if.then, label %if.end, !dbg !220

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @test_global_var1, align 4, !dbg !221
  store i32 %1, i32* %reader1, align 4, !dbg !222
  br label %if.end, !dbg !223

if.end:                                           ; preds = %if.then, %entry
  %2 = load i32, i32* @test_global_condition2, align 4, !dbg !224
  %cmp1 = icmp eq i32 %2, 1, !dbg !226
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !227

if.then2:                                         ; preds = %if.end
  %3 = load i32, i32* @test_global_var1, align 4, !dbg !228
  store i32 %3, i32* %reader2, align 4, !dbg !229
  br label %if.end3, !dbg !230

if.end3:                                          ; preds = %if.then2, %if.end
  %4 = load i32, i32* @test_global_var2, align 4, !dbg !231
  store i32 %4, i32* %reader3, align 4, !dbg !232
  %5 = load i32, i32* @test_global_var2, align 4, !dbg !233
  store i32 %5, i32* %reader4, align 4, !dbg !234
  ret void, !dbg !235
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer2() #0 !dbg !236 {
entry:
  call void @_sym_notify_basic_block(i64 93680512)
  %v.addr.i7 = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %unused.addr.i = alloca i32, align 4
  %v.addr.i = alloca i32, align 4
  %reader1.i = alloca i32, align 4
  %reader2.i = alloca i32, align 4
  %reader3.i = alloca i32, align 4
  %reader4.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i8* null, i1 true), !dbg !237
  call void @__schedule__(i32 17, i32 757, i32 1, i32 1, i8* @tco_write_buf, i32 1), !dbg !237
  store i8 86, i8* @tco_write_buf, align 1, !dbg !237
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 1, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !238
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !238
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !238
  call void @__schedule__(i32 18, i32 423, i32 1, i32 0, i8* %4, i32 4), !dbg !238
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !238
  %6 = icmp eq i8* null, %3, !dbg !238
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !238

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !238
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !238
  br label %entry.split.split, !dbg !238

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !238
  %tobool.i = icmp ne i32 %5, 0, !dbg !238
  %10 = icmp eq i8* null, %9, !dbg !240
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !240

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 93798976, i32 0, i32 1, i32 423), !dbg !240
  br label %entry.split.split.split.split, !dbg !240

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !240

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93799344), !dbg !241
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !241
  call void @__schedule__(i32 19, i32 424, i32 1, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !241
  %12 = load i32, i32* @nowayout, align 4, !dbg !241
  %13 = icmp eq i8* null, %11, !dbg !241
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !241

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !241
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !241
  br label %if.then.i.split.split, !dbg !241

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !241
  %tobool1.i = icmp ne i32 %12, 0, !dbg !241
  %17 = icmp eq i8* null, %16, !dbg !242
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !242

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 93799872, i32 1, i32 1, i32 424), !dbg !242
  br label %if.then.i.split.split.split.split, !dbg !242

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !242

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 93799952), !dbg !243
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !243
  call void @__schedule__(i32 20, i32 427, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !243
  store i8 0, i8* @tco_expect_close, align 1, !dbg !243
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !244
  call void @__schedule__(i32 21, i32 429, i32 1, i32 0, i8* @tco_write_buf, i32 1), !dbg !244
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !244
  %20 = icmp eq i8* null, %18, !dbg !244
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !244

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !244
  br label %if.then2.i.split.split, !dbg !244

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !244
  %conv.i = sext i8 %19 to i32, !dbg !244
  %23 = icmp eq i8* null, %22, !dbg !245
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !245

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !245
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !245
  br label %if.then2.i.split.split.split.split, !dbg !245

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !245
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !245
  %27 = icmp eq i8* null, %26, !dbg !246
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !246

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 93803136, i32 2, i32 1, i32 429), !dbg !246
  br label %if.then2.i.split.split.split.split.split.split, !dbg !246

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !246

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93803728), !dbg !247
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !247
  call void @__schedule__(i32 22, i32 430, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !247
  store i8 42, i8* @tco_expect_close, align 1, !dbg !247
  br label %if.end.i, !dbg !248

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93803248), !dbg !249
  br label %if.end5.i, !dbg !249

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 93803488), !dbg !250
  br label %i8xx_tco_write.exit, !dbg !250

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93790240), !dbg !251
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !251
  call void @__schedule__(i32 23, i32 279, i32 1, i32 0, i8* @tco1_rld, i32 1), !dbg !251
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !251
  %30 = icmp eq i8* null, %28, !dbg !251
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !251

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !251
  br label %i8xx_tco_write.exit.split.split, !dbg !251

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !251
  %conv.i6 = sext i8 %29 to i32, !dbg !251
  %33 = bitcast i32* %v.addr.i7 to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i7 to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i7, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i6, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i7 to i64, !dbg !253
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !253
  %39 = bitcast i32* %v.addr.i7 to i8*, !dbg !253
  call void @__schedule__(i32 24, i32 154, i32 1, i32 0, i8* %39, i32 4), !dbg !253
  %40 = load i32, i32* %v.addr.i7, align 4, !dbg !253
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !255
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !255
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !255
  call void @__schedule__(i32 25, i32 154, i32 1, i32 1, i8* %42, i32 4), !dbg !255
  store i32 %40, i32* %l.addr.i, align 4, !dbg !255
  %43 = bitcast i32* %v.addr.i7 to i8*, !dbg !256
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !256
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !257
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !258
  call void @__schedule__(i32 26, i32 759, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !258
  store i8 42, i8* @tco_expect_close, align 1, !dbg !258
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i1 true), !dbg !259
  call void @__schedule__(i32 27, i32 760, i32 1, i32 0, i8* @tco_expect_close, i32 1), !dbg !259
  %47 = load i8, i8* @tco_expect_close, align 1, !dbg !259
  %48 = icmp eq i8* null, %46, !dbg !259
  br i1 %48, label %i8xx_tco_write.exit.split.split.split.split, label %i8xx_tco_write.exit.split.split.split, !dbg !259

i8xx_tco_write.exit.split.split.split:            ; preds = %i8xx_tco_write.exit.split.split
  %49 = call i8* @_sym_build_sext(i8* %46, i8 24), !dbg !259
  br label %i8xx_tco_write.exit.split.split.split.split, !dbg !259

i8xx_tco_write.exit.split.split.split.split:      ; preds = %i8xx_tco_write.exit.split.split.split, %i8xx_tco_write.exit.split.split
  %50 = phi i8* [ null, %i8xx_tco_write.exit.split.split ], [ %49, %i8xx_tco_write.exit.split.split.split ], !dbg !259
  %conv = sext i8 %47 to i32, !dbg !259
  %51 = icmp eq i8* null, %50, !dbg !261
  br i1 %51, label %i8xx_tco_write.exit.split.split.split.split.split.split, label %i8xx_tco_write.exit.split.split.split.split.split, !dbg !261

i8xx_tco_write.exit.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split
  %52 = call i8* @_sym_build_integer(i64 42, i8 32), !dbg !261
  %53 = call i8* @_sym_build_equal(i8* %50, i8* %52), !dbg !261
  br label %i8xx_tco_write.exit.split.split.split.split.split.split, !dbg !261

i8xx_tco_write.exit.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split, %i8xx_tco_write.exit.split.split.split.split
  %54 = phi i8* [ null, %i8xx_tco_write.exit.split.split.split.split ], [ %53, %i8xx_tco_write.exit.split.split.split.split.split ], !dbg !261
  %cmp = icmp eq i32 %conv, 42, !dbg !261
  %55 = icmp eq i8* null, %54, !dbg !262
  br i1 %55, label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split, label %i8xx_tco_write.exit.split.split.split.split.split.split.split, !dbg !262

i8xx_tco_write.exit.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %54, i1 %cmp, i64 93682880, i32 3, i32 1, i32 760), !dbg !262
  br label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split, !dbg !262

i8xx_tco_write.exit.split.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split, %i8xx_tco_write.exit.split.split.split.split.split.split
  br i1 %cmp, label %if.then, label %if.end, !dbg !262

if.then:                                          ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93681200), !dbg !263
  %56 = bitcast i32* %reader1.i to i8*, !dbg !263
  %57 = bitcast i32* %reader2.i to i8*, !dbg !263
  %58 = bitcast i32* %reader3.i to i8*, !dbg !263
  %59 = bitcast i32* %reader4.i to i8*, !dbg !263
  %60 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i1 true), !dbg !266
  call void @__schedule__(i32 28, i32 747, i32 1, i32 0, i8* bitcast (i32* @test_global_condition1 to i8*), i32 4), !dbg !266
  %61 = load i32, i32* @test_global_condition1, align 4, !dbg !266
  %62 = icmp eq i8* null, %60, !dbg !267
  br i1 %62, label %if.then.split.split, label %if.then.split, !dbg !267

if.then.split:                                    ; preds = %if.then
  %63 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !267
  %64 = call i8* @_sym_build_equal(i8* %60, i8* %63), !dbg !267
  br label %if.then.split.split, !dbg !267

if.then.split.split:                              ; preds = %if.then.split, %if.then
  %65 = phi i8* [ null, %if.then ], [ %64, %if.then.split ], !dbg !267
  %cmp.i1 = icmp eq i32 %61, 1, !dbg !267
  %66 = icmp eq i8* null, %65, !dbg !268
  br i1 %66, label %if.then.split.split.split.split, label %if.then.split.split.split, !dbg !268

if.then.split.split.split:                        ; preds = %if.then.split.split
  call void @_sym_push_path_constraint_schedule(i8* %65, i1 %cmp.i1, i64 93819872, i32 4, i32 1, i32 747), !dbg !268
  br label %if.then.split.split.split.split, !dbg !268

if.then.split.split.split.split:                  ; preds = %if.then.split.split.split, %if.then.split.split
  br i1 %cmp.i1, label %if.then.i2, label %if.end.i3, !dbg !268

if.then.i2:                                       ; preds = %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93821520), !dbg !269
  %67 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !269
  call void @__schedule__(i32 29, i32 747, i32 1, i32 0, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !269
  %68 = load i32, i32* @test_global_var1, align 4, !dbg !269
  %69 = ptrtoint i32* %reader1.i to i64, !dbg !270
  call void @_sym_write_memory(i64 %69, i64 4, i8* %67, i1 true), !dbg !270
  %70 = bitcast i32* %reader1.i to i8*, !dbg !270
  call void @__schedule__(i32 30, i32 747, i32 1, i32 1, i8* %70, i32 4), !dbg !270
  store i32 %68, i32* %reader1.i, align 4, !dbg !270
  br label %if.end.i3, !dbg !271

if.end.i3:                                        ; preds = %if.then.i2, %if.then.split.split.split.split
  call void @_sym_notify_basic_block(i64 93788416), !dbg !272
  %71 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i1 true), !dbg !272
  call void @__schedule__(i32 31, i32 748, i32 1, i32 0, i8* bitcast (i32* @test_global_condition2 to i8*), i32 4), !dbg !272
  %72 = load i32, i32* @test_global_condition2, align 4, !dbg !272
  %73 = icmp eq i8* null, %71, !dbg !273
  br i1 %73, label %if.end.i3.split.split, label %if.end.i3.split, !dbg !273

if.end.i3.split:                                  ; preds = %if.end.i3
  %74 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !273
  %75 = call i8* @_sym_build_equal(i8* %71, i8* %74), !dbg !273
  br label %if.end.i3.split.split, !dbg !273

if.end.i3.split.split:                            ; preds = %if.end.i3.split, %if.end.i3
  %76 = phi i8* [ null, %if.end.i3 ], [ %75, %if.end.i3.split ], !dbg !273
  %cmp1.i = icmp eq i32 %72, 1, !dbg !273
  %77 = icmp eq i8* null, %76, !dbg !274
  br i1 %77, label %if.end.i3.split.split.split.split, label %if.end.i3.split.split.split, !dbg !274

if.end.i3.split.split.split:                      ; preds = %if.end.i3.split.split
  call void @_sym_push_path_constraint_schedule(i8* %76, i1 %cmp1.i, i64 93820352, i32 5, i32 1, i32 748), !dbg !274
  br label %if.end.i3.split.split.split.split, !dbg !274

if.end.i3.split.split.split.split:                ; preds = %if.end.i3.split.split.split, %if.end.i3.split.split
  br i1 %cmp1.i, label %if.then2.i4, label %JudgeCondi.exit, !dbg !274

if.then2.i4:                                      ; preds = %if.end.i3.split.split.split.split
  call void @_sym_notify_basic_block(i64 93821024), !dbg !275
  %78 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i1 true), !dbg !275
  call void @__schedule__(i32 32, i32 748, i32 1, i32 0, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !275
  %79 = load i32, i32* @test_global_var1, align 4, !dbg !275
  %80 = ptrtoint i32* %reader2.i to i64, !dbg !276
  call void @_sym_write_memory(i64 %80, i64 4, i8* %78, i1 true), !dbg !276
  %81 = bitcast i32* %reader2.i to i8*, !dbg !276
  call void @__schedule__(i32 33, i32 748, i32 1, i32 1, i8* %81, i32 4), !dbg !276
  store i32 %79, i32* %reader2.i, align 4, !dbg !276
  br label %JudgeCondi.exit, !dbg !277

JudgeCondi.exit:                                  ; preds = %if.then2.i4, %if.end.i3.split.split.split.split
  call void @_sym_notify_basic_block(i64 93826560), !dbg !278
  %82 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !278
  call void @__schedule__(i32 34, i32 750, i32 1, i32 0, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !278
  %83 = load i32, i32* @test_global_var2, align 4, !dbg !278
  %84 = ptrtoint i32* %reader3.i to i64, !dbg !279
  call void @_sym_write_memory(i64 %84, i64 4, i8* %82, i1 true), !dbg !279
  %85 = bitcast i32* %reader3.i to i8*, !dbg !279
  call void @__schedule__(i32 35, i32 750, i32 1, i32 1, i8* %85, i32 4), !dbg !279
  store i32 %83, i32* %reader3.i, align 4, !dbg !279
  %86 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i1 true), !dbg !280
  call void @__schedule__(i32 36, i32 751, i32 1, i32 0, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !280
  %87 = load i32, i32* @test_global_var2, align 4, !dbg !280
  %88 = ptrtoint i32* %reader4.i to i64, !dbg !281
  call void @_sym_write_memory(i64 %88, i64 4, i8* %86, i1 true), !dbg !281
  %89 = bitcast i32* %reader4.i to i8*, !dbg !281
  call void @__schedule__(i32 37, i32 751, i32 1, i32 1, i8* %89, i32 4), !dbg !281
  store i32 %87, i32* %reader4.i, align 4, !dbg !281
  %90 = bitcast i32* %reader1.i to i8*, !dbg !282
  %91 = bitcast i32* %reader2.i to i8*, !dbg !282
  %92 = bitcast i32* %reader3.i to i8*, !dbg !282
  %93 = bitcast i32* %reader4.i to i8*, !dbg !282
  br label %if.end, !dbg !283

if.end:                                           ; preds = %JudgeCondi.exit, %i8xx_tco_write.exit.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93681280), !dbg !284
  %94 = call i8* @_sym_read_memory(i64 ptrtoint (i64* @timer_alive to i64), i64 8, i1 true), !dbg !284
  call void @__schedule__(i32 38, i32 379, i32 1, i32 0, i8* bitcast (i64* @timer_alive to i8*), i32 8), !dbg !284
  %95 = load i64, i64* @timer_alive, align 8, !dbg !284
  %96 = icmp eq i8* null, %94, !dbg !284
  br i1 %96, label %if.end.split.split, label %if.end.split, !dbg !284

if.end.split:                                     ; preds = %if.end
  %97 = call i8* @_sym_build_trunc(i8* %94, i8 32), !dbg !284
  br label %if.end.split.split, !dbg !284

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %98 = phi i8* [ null, %if.end ], [ %97, %if.end.split ], !dbg !284
  %conv.i5 = trunc i64 %95 to i32, !dbg !284
  %99 = bitcast i32* %unused.addr.i to i8*
  %100 = bitcast i32* %v.addr.i to i8*
  %101 = ptrtoint i32* %unused.addr.i to i64
  call void @_sym_write_memory(i64 %101, i64 4, i8* null, i1 true)
  store i32 0, i32* %unused.addr.i, align 4
  %102 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %102, i64 4, i8* %98, i1 true)
  store i32 %conv.i5, i32* %v.addr.i, align 4
  %103 = ptrtoint i32* %v.addr.i to i64, !dbg !286
  call void @_sym_write_memory(i64 %103, i64 4, i8* null, i1 true), !dbg !286
  %104 = bitcast i32* %v.addr.i to i8*, !dbg !286
  call void @__schedule__(i32 39, i32 165, i32 1, i32 1, i8* %104, i32 4), !dbg !286
  store i32 0, i32* %v.addr.i, align 4, !dbg !286
  %105 = bitcast i32* %unused.addr.i to i8*, !dbg !288
  %106 = bitcast i32* %v.addr.i to i8*, !dbg !288
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !289
  call void @__schedule__(i32 40, i32 380, i32 1, i32 1, i8* @tco_expect_close, i32 1), !dbg !289
  store i8 0, i8* @tco_expect_close, align 1, !dbg !289
  %107 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i1 true), !dbg !290
  call void @__schedule__(i32 41, i32 764, i32 1, i32 0, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !290
  %108 = load i32, i32* @cnt1, align 4, !dbg !290
  %109 = icmp eq i8* null, %107, !dbg !290
  br i1 %109, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !290

if.end.split.split.split:                         ; preds = %if.end.split.split
  %110 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !290
  %111 = call i8* @_sym_build_add(i8* %107, i8* %110), !dbg !290
  br label %if.end.split.split.split.split, !dbg !290

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  %112 = phi i8* [ null, %if.end.split.split ], [ %111, %if.end.split.split.split ], !dbg !290
  %inc = add nsw i32 %108, 1, !dbg !290
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt1 to i64), i64 4, i8* %112, i1 true), !dbg !290
  call void @__schedule__(i32 42, i32 764, i32 1, i32 1, i8* bitcast (i32* @cnt1 to i8*), i32 4), !dbg !290
  store i32 %inc, i32* @cnt1, align 4, !dbg !290
  call void @__schedule__(i32 -1, i32 766, i32 1, i32 3, i8* null, i32 -1), !dbg !291
  ret void, !dbg !291
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @closer1() #0 !dbg !292 {
entry:
  call void @_sym_notify_basic_block(i64 93684016)
  %v.addr.i3 = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %unused.addr.i = alloca i32, align 4
  %v.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  %0 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i1 true), !dbg !293
  call void @__schedule__(i32 43, i32 770, i32 0, i32 0, i8* bitcast (i32* @test_global_condition3 to i8*), i32 4), !dbg !293
  %1 = load i32, i32* @test_global_condition3, align 4, !dbg !293
  %2 = icmp eq i8* null, %0, !dbg !295
  br i1 %2, label %entry.split.split, label %entry.split, !dbg !295

entry.split:                                      ; preds = %entry
  %3 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !295
  %4 = call i8* @_sym_build_equal(i8* %0, i8* %3), !dbg !295
  br label %entry.split.split, !dbg !295

entry.split.split:                                ; preds = %entry.split, %entry
  %5 = phi i8* [ null, %entry ], [ %4, %entry.split ], !dbg !295
  %cmp = icmp eq i32 %1, 1, !dbg !295
  %6 = icmp eq i8* null, %5, !dbg !296
  br i1 %6, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !296

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %5, i1 %cmp, i64 93686192, i32 6, i32 0, i32 770), !dbg !296
  br label %entry.split.split.split.split, !dbg !296

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %cmp, label %if.then, label %if.else, !dbg !296

if.then:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93684592), !dbg !297
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var1 to i64), i64 4, i8* null, i1 true), !dbg !297
  call void @__schedule__(i32 44, i32 771, i32 0, i32 1, i8* bitcast (i32* @test_global_var1 to i8*), i32 4), !dbg !297
  store i32 17, i32* @test_global_var1, align 4, !dbg !297
  br label %if.end, !dbg !299

if.else:                                          ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93684672), !dbg !300
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_var2 to i64), i64 4, i8* null, i1 true), !dbg !300
  call void @__schedule__(i32 45, i32 773, i32 0, i32 1, i8* bitcast (i32* @test_global_var2 to i8*), i32 4), !dbg !300
  store i32 34, i32* @test_global_var2, align 4, !dbg !300
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  call void @_sym_notify_basic_block(i64 93684752), !dbg !302
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i8* null, i1 true), !dbg !302
  call void @__schedule__(i32 46, i32 775, i32 0, i32 1, i8* @tco_write_buf, i32 1), !dbg !302
  store i8 86, i8* @tco_write_buf, align 1, !dbg !302
  %7 = bitcast i32* %len.addr.i to i8*
  %8 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %8, i64 4, i8* null, i1 true)
  store i32 1, i32* %len.addr.i, align 4
  %9 = ptrtoint i32* %len.addr.i to i64, !dbg !303
  %10 = call i8* @_sym_read_memory(i64 %9, i64 4, i1 true), !dbg !303
  %11 = bitcast i32* %len.addr.i to i8*, !dbg !303
  call void @__schedule__(i32 47, i32 423, i32 0, i32 0, i8* %11, i32 4), !dbg !303
  %12 = load i32, i32* %len.addr.i, align 4, !dbg !303
  %13 = icmp eq i8* null, %10, !dbg !303
  br i1 %13, label %if.end.split.split, label %if.end.split, !dbg !303

if.end.split:                                     ; preds = %if.end
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !303
  %15 = call i8* @_sym_build_not_equal(i8* %10, i8* %14), !dbg !303
  br label %if.end.split.split, !dbg !303

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %16 = phi i8* [ null, %if.end ], [ %15, %if.end.split ], !dbg !303
  %tobool.i = icmp ne i32 %12, 0, !dbg !303
  %17 = icmp eq i8* null, %16, !dbg !305
  br i1 %17, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !305

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool.i, i64 93787744, i32 7, i32 0, i32 423), !dbg !305
  br label %if.end.split.split.split.split, !dbg !305

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !305

if.then.i:                                        ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 93790320), !dbg !306
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !306
  call void @__schedule__(i32 48, i32 424, i32 0, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !306
  %19 = load i32, i32* @nowayout, align 4, !dbg !306
  %20 = icmp eq i8* null, %18, !dbg !306
  br i1 %20, label %if.then.i.split.split, label %if.then.i.split, !dbg !306

if.then.i.split:                                  ; preds = %if.then.i
  %21 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !306
  %22 = call i8* @_sym_build_not_equal(i8* %18, i8* %21), !dbg !306
  br label %if.then.i.split.split, !dbg !306

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %23 = phi i8* [ null, %if.then.i ], [ %22, %if.then.i.split ], !dbg !306
  %tobool1.i = icmp ne i32 %19, 0, !dbg !306
  %24 = icmp eq i8* null, %23, !dbg !307
  br i1 %24, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !307

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %23, i1 %tobool1.i, i64 93790080, i32 8, i32 0, i32 424), !dbg !307
  br label %if.then.i.split.split.split.split, !dbg !307

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !307

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 93802640), !dbg !308
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !308
  call void @__schedule__(i32 49, i32 427, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !308
  store i8 0, i8* @tco_expect_close, align 1, !dbg !308
  %25 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !309
  call void @__schedule__(i32 50, i32 429, i32 0, i32 0, i8* @tco_write_buf, i32 1), !dbg !309
  %26 = load i8, i8* @tco_write_buf, align 1, !dbg !309
  %27 = icmp eq i8* null, %25, !dbg !309
  br i1 %27, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !309

if.then2.i.split:                                 ; preds = %if.then2.i
  %28 = call i8* @_sym_build_sext(i8* %25, i8 24), !dbg !309
  br label %if.then2.i.split.split, !dbg !309

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %29 = phi i8* [ null, %if.then2.i ], [ %28, %if.then2.i.split ], !dbg !309
  %conv.i = sext i8 %26 to i32, !dbg !309
  %30 = icmp eq i8* null, %29, !dbg !310
  br i1 %30, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !310

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %31 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !310
  %32 = call i8* @_sym_build_equal(i8* %29, i8* %31), !dbg !310
  br label %if.then2.i.split.split.split.split, !dbg !310

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %33 = phi i8* [ null, %if.then2.i.split.split ], [ %32, %if.then2.i.split.split.split ], !dbg !310
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !310
  %34 = icmp eq i8* null, %33, !dbg !311
  br i1 %34, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !311

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %33, i1 %cmp.i, i64 93673968, i32 9, i32 0, i32 429), !dbg !311
  br label %if.then2.i.split.split.split.split.split.split, !dbg !311

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !311

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93674528), !dbg !312
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !312
  call void @__schedule__(i32 51, i32 430, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !312
  store i8 42, i8* @tco_expect_close, align 1, !dbg !312
  br label %if.end.i, !dbg !313

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93674048), !dbg !314
  br label %if.end5.i, !dbg !314

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 93674288), !dbg !315
  br label %i8xx_tco_write.exit, !dbg !315

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 93790160), !dbg !316
  %35 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !316
  call void @__schedule__(i32 52, i32 279, i32 0, i32 0, i8* @tco1_rld, i32 1), !dbg !316
  %36 = load i8, i8* @tco1_rld, align 1, !dbg !316
  %37 = icmp eq i8* null, %35, !dbg !316
  br i1 %37, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !316

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %38 = call i8* @_sym_build_sext(i8* %35, i8 24), !dbg !316
  br label %i8xx_tco_write.exit.split.split, !dbg !316

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %39 = phi i8* [ null, %i8xx_tco_write.exit ], [ %38, %i8xx_tco_write.exit.split ], !dbg !316
  %conv.i2 = sext i8 %36 to i32, !dbg !316
  %40 = bitcast i32* %v.addr.i3 to i8*
  %41 = bitcast i32* %l.addr.i to i8*
  %42 = ptrtoint i32* %v.addr.i3 to i64
  call void @_sym_write_memory(i64 %42, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i3, align 4
  %43 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %43, i64 4, i8* %39, i1 true)
  store i32 %conv.i2, i32* %l.addr.i, align 4
  %44 = ptrtoint i32* %v.addr.i3 to i64, !dbg !318
  %45 = call i8* @_sym_read_memory(i64 %44, i64 4, i1 true), !dbg !318
  %46 = bitcast i32* %v.addr.i3 to i8*, !dbg !318
  call void @__schedule__(i32 53, i32 154, i32 0, i32 0, i8* %46, i32 4), !dbg !318
  %47 = load i32, i32* %v.addr.i3, align 4, !dbg !318
  %48 = ptrtoint i32* %l.addr.i to i64, !dbg !320
  call void @_sym_write_memory(i64 %48, i64 4, i8* %45, i1 true), !dbg !320
  %49 = bitcast i32* %l.addr.i to i8*, !dbg !320
  call void @__schedule__(i32 54, i32 154, i32 0, i32 1, i8* %49, i32 4), !dbg !320
  store i32 %47, i32* %l.addr.i, align 4, !dbg !320
  %50 = bitcast i32* %v.addr.i3 to i8*, !dbg !321
  %51 = bitcast i32* %l.addr.i to i8*, !dbg !321
  %52 = bitcast i32* %len.addr.i to i8*, !dbg !322
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !323
  call void @__schedule__(i32 55, i32 777, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !323
  store i8 42, i8* @tco_expect_close, align 1, !dbg !323
  %53 = call i8* @_sym_read_memory(i64 ptrtoint (i64* @timer_alive to i64), i64 8, i1 true), !dbg !324
  call void @__schedule__(i32 56, i32 379, i32 0, i32 0, i8* bitcast (i64* @timer_alive to i8*), i32 8), !dbg !324
  %54 = load i64, i64* @timer_alive, align 8, !dbg !324
  %55 = icmp eq i8* null, %53, !dbg !324
  br i1 %55, label %i8xx_tco_write.exit.split.split.split.split, label %i8xx_tco_write.exit.split.split.split, !dbg !324

i8xx_tco_write.exit.split.split.split:            ; preds = %i8xx_tco_write.exit.split.split
  %56 = call i8* @_sym_build_trunc(i8* %53, i8 32), !dbg !324
  br label %i8xx_tco_write.exit.split.split.split.split, !dbg !324

i8xx_tco_write.exit.split.split.split.split:      ; preds = %i8xx_tco_write.exit.split.split.split, %i8xx_tco_write.exit.split.split
  %57 = phi i8* [ null, %i8xx_tco_write.exit.split.split ], [ %56, %i8xx_tco_write.exit.split.split.split ], !dbg !324
  %conv.i1 = trunc i64 %54 to i32, !dbg !324
  %58 = bitcast i32* %unused.addr.i to i8*
  %59 = bitcast i32* %v.addr.i to i8*
  %60 = ptrtoint i32* %unused.addr.i to i64
  call void @_sym_write_memory(i64 %60, i64 4, i8* null, i1 true)
  store i32 0, i32* %unused.addr.i, align 4
  %61 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %61, i64 4, i8* %57, i1 true)
  store i32 %conv.i1, i32* %v.addr.i, align 4
  %62 = ptrtoint i32* %v.addr.i to i64, !dbg !326
  call void @_sym_write_memory(i64 %62, i64 4, i8* null, i1 true), !dbg !326
  %63 = bitcast i32* %v.addr.i to i8*, !dbg !326
  call void @__schedule__(i32 57, i32 165, i32 0, i32 1, i8* %63, i32 4), !dbg !326
  store i32 0, i32* %v.addr.i, align 4, !dbg !326
  %64 = bitcast i32* %unused.addr.i to i8*, !dbg !328
  %65 = bitcast i32* %v.addr.i to i8*, !dbg !328
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !329
  call void @__schedule__(i32 58, i32 380, i32 0, i32 1, i8* @tco_expect_close, i32 1), !dbg !329
  store i8 0, i8* @tco_expect_close, align 1, !dbg !329
  %66 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i1 true), !dbg !330
  call void @__schedule__(i32 59, i32 779, i32 0, i32 0, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !330
  %67 = load i32, i32* @cnt2, align 4, !dbg !330
  %68 = icmp eq i8* null, %66, !dbg !330
  br i1 %68, label %i8xx_tco_write.exit.split.split.split.split.split.split, label %i8xx_tco_write.exit.split.split.split.split.split, !dbg !330

i8xx_tco_write.exit.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split
  %69 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !330
  %70 = call i8* @_sym_build_add(i8* %66, i8* %69), !dbg !330
  br label %i8xx_tco_write.exit.split.split.split.split.split.split, !dbg !330

i8xx_tco_write.exit.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split, %i8xx_tco_write.exit.split.split.split.split
  %71 = phi i8* [ null, %i8xx_tco_write.exit.split.split.split.split ], [ %70, %i8xx_tco_write.exit.split.split.split.split.split ], !dbg !330
  %inc = add nsw i32 %67, 1, !dbg !330
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt2 to i64), i64 4, i8* %71, i1 true), !dbg !330
  call void @__schedule__(i32 60, i32 779, i32 0, i32 1, i8* bitcast (i32* @cnt2 to i8*), i32 4), !dbg !330
  store i32 %inc, i32* @cnt2, align 4, !dbg !330
  %72 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i1 true), !dbg !331
  call void @__schedule__(i32 61, i32 780, i32 0, i32 0, i8* bitcast (i32* @test_global_condition4 to i8*), i32 4), !dbg !331
  %73 = load i32, i32* @test_global_condition4, align 4, !dbg !331
  %74 = icmp eq i8* null, %72, !dbg !333
  br i1 %74, label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split, label %i8xx_tco_write.exit.split.split.split.split.split.split.split, !dbg !333

i8xx_tco_write.exit.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split
  %75 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !333
  %76 = call i8* @_sym_build_equal(i8* %72, i8* %75), !dbg !333
  br label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split, !dbg !333

i8xx_tco_write.exit.split.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split, %i8xx_tco_write.exit.split.split.split.split.split.split
  %77 = phi i8* [ null, %i8xx_tco_write.exit.split.split.split.split.split.split ], [ %76, %i8xx_tco_write.exit.split.split.split.split.split.split.split ], !dbg !333
  %cmp1 = icmp eq i32 %73, 1, !dbg !333
  %78 = icmp eq i8* null, %77, !dbg !334
  br i1 %78, label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split.split.split, label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split.split, !dbg !334

i8xx_tco_write.exit.split.split.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %77, i1 %cmp1, i64 93688640, i32 10, i32 0, i32 780), !dbg !334
  br label %i8xx_tco_write.exit.split.split.split.split.split.split.split.split.split.split, !dbg !334

i8xx_tco_write.exit.split.split.split.split.split.split.split.split.split.split: ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split.split.split, %i8xx_tco_write.exit.split.split.split.split.split.split.split.split
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !334

if.then2:                                         ; preds = %i8xx_tco_write.exit.split.split.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93684832), !dbg !335
  call void @_sym_write_memory(i64 ptrtoint (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 9000) to i64), i64 4, i8* null, i1 true), !dbg !335
  call void @__schedule__(i32 62, i32 780, i32 0, i32 1, i8* bitcast (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 9000) to i8*), i32 4), !dbg !335
  store i32 999, i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 9000), align 16, !dbg !335
  br label %if.end3, !dbg !336

if.end3:                                          ; preds = %if.then2, %i8xx_tco_write.exit.split.split.split.split.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93684912), !dbg !337
  call void @__schedule__(i32 -1, i32 782, i32 0, i32 3, i8* null, i32 -1), !dbg !337
  ret void, !dbg !337
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer1() #0 !dbg !338 {
entry:
  call void @_sym_notify_basic_block(i64 93689792)
  %v.addr.i = alloca i32, align 4
  %l.addr.i = alloca i32, align 4
  %len.addr.i = alloca i32, align 4
  %i = alloca i32, align 4
  %maxnum = alloca i32, align 4
  %mininum = alloca i32, align 4
  %0 = bitcast i32* %len.addr.i to i8*
  %1 = ptrtoint i32* %len.addr.i to i64
  call void @_sym_write_memory(i64 %1, i64 4, i8* null, i1 true)
  store i32 0, i32* %len.addr.i, align 4
  %2 = ptrtoint i32* %len.addr.i to i64, !dbg !339
  %3 = call i8* @_sym_read_memory(i64 %2, i64 4, i1 true), !dbg !339
  %4 = bitcast i32* %len.addr.i to i8*, !dbg !339
  call void @__schedule__(i32 63, i32 423, i32 2, i32 0, i8* %4, i32 4), !dbg !339
  %5 = load i32, i32* %len.addr.i, align 4, !dbg !339
  %6 = icmp eq i8* null, %3, !dbg !339
  br i1 %6, label %entry.split.split, label %entry.split, !dbg !339

entry.split:                                      ; preds = %entry
  %7 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !339
  %8 = call i8* @_sym_build_not_equal(i8* %3, i8* %7), !dbg !339
  br label %entry.split.split, !dbg !339

entry.split.split:                                ; preds = %entry.split, %entry
  %9 = phi i8* [ null, %entry ], [ %8, %entry.split ], !dbg !339
  %tobool.i = icmp ne i32 %5, 0, !dbg !339
  %10 = icmp eq i8* null, %9, !dbg !341
  br i1 %10, label %entry.split.split.split.split, label %entry.split.split.split, !dbg !341

entry.split.split.split:                          ; preds = %entry.split.split
  call void @_sym_push_path_constraint_schedule(i8* %9, i1 %tobool.i, i64 93831936, i32 11, i32 2, i32 423), !dbg !341
  br label %entry.split.split.split.split, !dbg !341

entry.split.split.split.split:                    ; preds = %entry.split.split.split, %entry.split.split
  br i1 %tobool.i, label %if.then.i, label %i8xx_tco_write.exit, !dbg !341

if.then.i:                                        ; preds = %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93832336), !dbg !342
  %11 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @nowayout to i64), i64 4, i1 true), !dbg !342
  call void @__schedule__(i32 64, i32 424, i32 2, i32 0, i8* bitcast (i32* @nowayout to i8*), i32 4), !dbg !342
  %12 = load i32, i32* @nowayout, align 4, !dbg !342
  %13 = icmp eq i8* null, %11, !dbg !342
  br i1 %13, label %if.then.i.split.split, label %if.then.i.split, !dbg !342

if.then.i.split:                                  ; preds = %if.then.i
  %14 = call i8* @_sym_build_integer(i64 0, i8 32), !dbg !342
  %15 = call i8* @_sym_build_not_equal(i8* %11, i8* %14), !dbg !342
  br label %if.then.i.split.split, !dbg !342

if.then.i.split.split:                            ; preds = %if.then.i.split, %if.then.i
  %16 = phi i8* [ null, %if.then.i ], [ %15, %if.then.i.split ], !dbg !342
  %tobool1.i = icmp ne i32 %12, 0, !dbg !342
  %17 = icmp eq i8* null, %16, !dbg !343
  br i1 %17, label %if.then.i.split.split.split.split, label %if.then.i.split.split.split, !dbg !343

if.then.i.split.split.split:                      ; preds = %if.then.i.split.split
  call void @_sym_push_path_constraint_schedule(i8* %16, i1 %tobool1.i, i64 93832864, i32 12, i32 2, i32 424), !dbg !343
  br label %if.then.i.split.split.split.split, !dbg !343

if.then.i.split.split.split.split:                ; preds = %if.then.i.split.split.split, %if.then.i.split.split
  br i1 %tobool1.i, label %if.end5.i, label %if.then2.i, !dbg !343

if.then2.i:                                       ; preds = %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 93832944), !dbg !344
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !344
  call void @__schedule__(i32 65, i32 427, i32 2, i32 1, i8* @tco_expect_close, i32 1), !dbg !344
  store i8 0, i8* @tco_expect_close, align 1, !dbg !344
  %18 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco_write_buf to i64), i64 1, i1 true), !dbg !345
  call void @__schedule__(i32 66, i32 429, i32 2, i32 0, i8* @tco_write_buf, i32 1), !dbg !345
  %19 = load i8, i8* @tco_write_buf, align 1, !dbg !345
  %20 = icmp eq i8* null, %18, !dbg !345
  br i1 %20, label %if.then2.i.split.split, label %if.then2.i.split, !dbg !345

if.then2.i.split:                                 ; preds = %if.then2.i
  %21 = call i8* @_sym_build_sext(i8* %18, i8 24), !dbg !345
  br label %if.then2.i.split.split, !dbg !345

if.then2.i.split.split:                           ; preds = %if.then2.i.split, %if.then2.i
  %22 = phi i8* [ null, %if.then2.i ], [ %21, %if.then2.i.split ], !dbg !345
  %conv.i = sext i8 %19 to i32, !dbg !345
  %23 = icmp eq i8* null, %22, !dbg !346
  br i1 %23, label %if.then2.i.split.split.split.split, label %if.then2.i.split.split.split, !dbg !346

if.then2.i.split.split.split:                     ; preds = %if.then2.i.split.split
  %24 = call i8* @_sym_build_integer(i64 86, i8 32), !dbg !346
  %25 = call i8* @_sym_build_equal(i8* %22, i8* %24), !dbg !346
  br label %if.then2.i.split.split.split.split, !dbg !346

if.then2.i.split.split.split.split:               ; preds = %if.then2.i.split.split.split, %if.then2.i.split.split
  %26 = phi i8* [ null, %if.then2.i.split.split ], [ %25, %if.then2.i.split.split.split ], !dbg !346
  %cmp.i = icmp eq i32 %conv.i, 86, !dbg !346
  %27 = icmp eq i8* null, %26, !dbg !347
  br i1 %27, label %if.then2.i.split.split.split.split.split.split, label %if.then2.i.split.split.split.split.split, !dbg !347

if.then2.i.split.split.split.split.split:         ; preds = %if.then2.i.split.split.split.split
  call void @_sym_push_path_constraint_schedule(i8* %26, i1 %cmp.i, i64 93833712, i32 13, i32 2, i32 429), !dbg !347
  br label %if.then2.i.split.split.split.split.split.split, !dbg !347

if.then2.i.split.split.split.split.split.split:   ; preds = %if.then2.i.split.split.split.split.split, %if.then2.i.split.split.split.split
  br i1 %cmp.i, label %if.then4.i, label %if.end.i, !dbg !347

if.then4.i:                                       ; preds = %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93834304), !dbg !348
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !348
  call void @__schedule__(i32 67, i32 430, i32 2, i32 1, i8* @tco_expect_close, i32 1), !dbg !348
  store i8 42, i8* @tco_expect_close, align 1, !dbg !348
  br label %if.end.i, !dbg !349

if.end.i:                                         ; preds = %if.then4.i, %if.then2.i.split.split.split.split.split.split
  call void @_sym_notify_basic_block(i64 93833824), !dbg !350
  br label %if.end5.i, !dbg !350

if.end5.i:                                        ; preds = %if.end.i, %if.then.i.split.split.split.split
  call void @_sym_notify_basic_block(i64 93834064), !dbg !351
  br label %i8xx_tco_write.exit, !dbg !351

i8xx_tco_write.exit:                              ; preds = %if.end5.i, %entry.split.split.split.split
  call void @_sym_notify_basic_block(i64 93799264), !dbg !352
  %28 = call i8* @_sym_read_memory(i64 ptrtoint (i8* @tco1_rld to i64), i64 1, i1 true), !dbg !352
  call void @__schedule__(i32 68, i32 279, i32 2, i32 0, i8* @tco1_rld, i32 1), !dbg !352
  %29 = load i8, i8* @tco1_rld, align 1, !dbg !352
  %30 = icmp eq i8* null, %28, !dbg !352
  br i1 %30, label %i8xx_tco_write.exit.split.split, label %i8xx_tco_write.exit.split, !dbg !352

i8xx_tco_write.exit.split:                        ; preds = %i8xx_tco_write.exit
  %31 = call i8* @_sym_build_sext(i8* %28, i8 24), !dbg !352
  br label %i8xx_tco_write.exit.split.split, !dbg !352

i8xx_tco_write.exit.split.split:                  ; preds = %i8xx_tco_write.exit.split, %i8xx_tco_write.exit
  %32 = phi i8* [ null, %i8xx_tco_write.exit ], [ %31, %i8xx_tco_write.exit.split ], !dbg !352
  %conv.i1 = sext i8 %29 to i32, !dbg !352
  %33 = bitcast i32* %v.addr.i to i8*
  %34 = bitcast i32* %l.addr.i to i8*
  %35 = ptrtoint i32* %v.addr.i to i64
  call void @_sym_write_memory(i64 %35, i64 4, i8* null, i1 true)
  store i32 1, i32* %v.addr.i, align 4
  %36 = ptrtoint i32* %l.addr.i to i64
  call void @_sym_write_memory(i64 %36, i64 4, i8* %32, i1 true)
  store i32 %conv.i1, i32* %l.addr.i, align 4
  %37 = ptrtoint i32* %v.addr.i to i64, !dbg !354
  %38 = call i8* @_sym_read_memory(i64 %37, i64 4, i1 true), !dbg !354
  %39 = bitcast i32* %v.addr.i to i8*, !dbg !354
  call void @__schedule__(i32 69, i32 154, i32 2, i32 0, i8* %39, i32 4), !dbg !354
  %40 = load i32, i32* %v.addr.i, align 4, !dbg !354
  %41 = ptrtoint i32* %l.addr.i to i64, !dbg !356
  call void @_sym_write_memory(i64 %41, i64 4, i8* %38, i1 true), !dbg !356
  %42 = bitcast i32* %l.addr.i to i8*, !dbg !356
  call void @__schedule__(i32 70, i32 154, i32 2, i32 1, i8* %42, i32 4), !dbg !356
  store i32 %40, i32* %l.addr.i, align 4, !dbg !356
  %43 = bitcast i32* %v.addr.i to i8*, !dbg !357
  %44 = bitcast i32* %l.addr.i to i8*, !dbg !357
  %45 = bitcast i32* %len.addr.i to i8*, !dbg !358
  %46 = call i8* @_sym_read_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i1 true), !dbg !359
  call void @__schedule__(i32 71, i32 787, i32 2, i32 0, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !359
  %47 = load i32, i32* @cnt3, align 4, !dbg !359
  %48 = icmp eq i8* null, %46, !dbg !359
  br i1 %48, label %i8xx_tco_write.exit.split.split.split.split, label %i8xx_tco_write.exit.split.split.split, !dbg !359

i8xx_tco_write.exit.split.split.split:            ; preds = %i8xx_tco_write.exit.split.split
  %49 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !359
  %50 = call i8* @_sym_build_add(i8* %46, i8* %49), !dbg !359
  br label %i8xx_tco_write.exit.split.split.split.split, !dbg !359

i8xx_tco_write.exit.split.split.split.split:      ; preds = %i8xx_tco_write.exit.split.split.split, %i8xx_tco_write.exit.split.split
  %51 = phi i8* [ null, %i8xx_tco_write.exit.split.split ], [ %50, %i8xx_tco_write.exit.split.split.split ], !dbg !359
  %inc = add nsw i32 %47, 1, !dbg !359
  call void @_sym_write_memory(i64 ptrtoint (i32* @cnt3 to i64), i64 4, i8* %51, i1 true), !dbg !359
  call void @__schedule__(i32 72, i32 787, i32 2, i32 1, i8* bitcast (i32* @cnt3 to i8*), i32 4), !dbg !359
  store i32 %inc, i32* @cnt3, align 4, !dbg !359
  %52 = ptrtoint i32* %i to i64, !dbg !360
  call void @_sym_write_memory(i64 %52, i64 4, i8* null, i1 true), !dbg !360
  %53 = bitcast i32* %i to i8*, !dbg !360
  call void @__schedule__(i32 73, i32 788, i32 2, i32 1, i8* %53, i32 4), !dbg !360
  store i32 0, i32* %i, align 4, !dbg !360
  %54 = ptrtoint i32* %i to i64, !dbg !361
  call void @_sym_write_memory(i64 %54, i64 4, i8* null, i1 true), !dbg !361
  %55 = bitcast i32* %i to i8*, !dbg !361
  call void @__schedule__(i32 74, i32 790, i32 2, i32 1, i8* %55, i32 4), !dbg !361
  store i32 0, i32* %i, align 4, !dbg !361
  br label %for.cond, !dbg !363

for.cond:                                         ; preds = %for.inc.split.split, %i8xx_tco_write.exit.split.split.split.split
  call void @_sym_notify_basic_block(i64 93689872), !dbg !364
  %56 = ptrtoint i32* %i to i64, !dbg !364
  %57 = call i8* @_sym_read_memory(i64 %56, i64 4, i1 true), !dbg !364
  %58 = bitcast i32* %i to i8*, !dbg !364
  call void @__schedule__(i32 75, i32 790, i32 2, i32 0, i8* %58, i32 4), !dbg !364
  %59 = load i32, i32* %i, align 4, !dbg !364
  %60 = icmp eq i8* null, %57, !dbg !366
  br i1 %60, label %for.cond.split.split, label %for.cond.split, !dbg !366

for.cond.split:                                   ; preds = %for.cond
  %61 = call i8* @_sym_build_integer(i64 5, i8 32), !dbg !366
  %62 = call i8* @_sym_build_signed_less_than(i8* %57, i8* %61), !dbg !366
  br label %for.cond.split.split, !dbg !366

for.cond.split.split:                             ; preds = %for.cond.split, %for.cond
  %63 = phi i8* [ null, %for.cond ], [ %62, %for.cond.split ], !dbg !366
  %cmp = icmp slt i32 %59, 5, !dbg !366
  %64 = icmp eq i8* null, %63, !dbg !367
  br i1 %64, label %for.cond.split.split.split.split, label %for.cond.split.split.split, !dbg !367

for.cond.split.split.split:                       ; preds = %for.cond.split.split
  call void @_sym_push_path_constraint_schedule(i8* %63, i1 %cmp, i64 93695216, i32 14, i32 2, i32 790), !dbg !367
  br label %for.cond.split.split.split.split, !dbg !367

for.cond.split.split.split.split:                 ; preds = %for.cond.split.split.split, %for.cond.split.split
  br i1 %cmp, label %for.body, label %for.end, !dbg !367

for.body:                                         ; preds = %for.cond.split.split.split.split
  call void @_sym_notify_basic_block(i64 93689952), !dbg !368
  %65 = ptrtoint i32* %i to i64, !dbg !368
  %66 = call i8* @_sym_read_memory(i64 %65, i64 4, i1 true), !dbg !368
  %67 = bitcast i32* %i to i8*, !dbg !368
  call void @__schedule__(i32 76, i32 791, i32 2, i32 0, i8* %67, i32 4), !dbg !368
  %68 = load i32, i32* %i, align 4, !dbg !368
  %69 = icmp eq i8* null, %66, !dbg !371
  br i1 %69, label %for.body.split.split, label %for.body.split, !dbg !371

for.body.split:                                   ; preds = %for.body
  %70 = call i8* @_sym_build_integer(i64 4, i8 32), !dbg !371
  %71 = call i8* @_sym_build_equal(i8* %66, i8* %70), !dbg !371
  br label %for.body.split.split, !dbg !371

for.body.split.split:                             ; preds = %for.body.split, %for.body
  %72 = phi i8* [ null, %for.body ], [ %71, %for.body.split ], !dbg !371
  %cmp1 = icmp eq i32 %68, 4, !dbg !371
  %73 = icmp eq i8* null, %72, !dbg !372
  br i1 %73, label %for.body.split.split.split.split, label %for.body.split.split.split, !dbg !372

for.body.split.split.split:                       ; preds = %for.body.split.split
  call void @_sym_push_path_constraint_schedule(i8* %72, i1 %cmp1, i64 93695744, i32 15, i32 2, i32 791), !dbg !372
  br label %for.body.split.split.split.split, !dbg !372

for.body.split.split.split.split:                 ; preds = %for.body.split.split.split, %for.body.split.split
  br i1 %cmp1, label %if.then, label %if.end, !dbg !372

if.then:                                          ; preds = %for.body.split.split.split.split
  call void @_sym_notify_basic_block(i64 93690032), !dbg !373
  call void @_sym_write_memory(i64 ptrtoint (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 4) to i64), i64 4, i8* null, i1 true), !dbg !373
  call void @__schedule__(i32 77, i32 791, i32 2, i32 1, i8* bitcast (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 4) to i8*), i32 4), !dbg !373
  store i32 1, i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 4), align 16, !dbg !373
  br label %if.end, !dbg !374

if.end:                                           ; preds = %if.then, %for.body.split.split.split.split
  call void @_sym_notify_basic_block(i64 93690112), !dbg !375
  %74 = ptrtoint i32* %i to i64, !dbg !375
  %75 = call i8* @_sym_read_memory(i64 %74, i64 4, i1 true), !dbg !375
  %76 = bitcast i32* %i to i8*, !dbg !375
  call void @__schedule__(i32 78, i32 792, i32 2, i32 0, i8* %76, i32 4), !dbg !375
  %77 = load i32, i32* %i, align 4, !dbg !375
  %78 = icmp eq i8* null, %75, !dbg !377
  br i1 %78, label %if.end.split.split, label %if.end.split, !dbg !377

if.end.split:                                     ; preds = %if.end
  %79 = call i8* @_sym_build_integer(i64 6, i8 32), !dbg !377
  %80 = call i8* @_sym_build_equal(i8* %75, i8* %79), !dbg !377
  br label %if.end.split.split, !dbg !377

if.end.split.split:                               ; preds = %if.end.split, %if.end
  %81 = phi i8* [ null, %if.end ], [ %80, %if.end.split ], !dbg !377
  %cmp2 = icmp eq i32 %77, 6, !dbg !377
  %82 = icmp eq i8* null, %81, !dbg !378
  br i1 %82, label %if.end.split.split.split.split, label %if.end.split.split.split, !dbg !378

if.end.split.split.split:                         ; preds = %if.end.split.split
  call void @_sym_push_path_constraint_schedule(i8* %81, i1 %cmp2, i64 93696672, i32 16, i32 2, i32 792), !dbg !378
  br label %if.end.split.split.split.split, !dbg !378

if.end.split.split.split.split:                   ; preds = %if.end.split.split.split, %if.end.split.split
  br i1 %cmp2, label %if.then3, label %if.end4, !dbg !378

if.then3:                                         ; preds = %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 93690192), !dbg !379
  call void @_sym_write_memory(i64 ptrtoint (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 4) to i64), i64 4, i8* null, i1 true), !dbg !379
  call void @__schedule__(i32 79, i32 792, i32 2, i32 1, i8* bitcast (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 4) to i8*), i32 4), !dbg !379
  store i32 1, i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 4), align 16, !dbg !379
  br label %if.end4, !dbg !380

if.end4:                                          ; preds = %if.then3, %if.end.split.split.split.split
  call void @_sym_notify_basic_block(i64 93690272), !dbg !381
  br label %for.inc, !dbg !381

for.inc:                                          ; preds = %if.end4
  call void @_sym_notify_basic_block(i64 93690352), !dbg !382
  %83 = ptrtoint i32* %i to i64, !dbg !382
  %84 = call i8* @_sym_read_memory(i64 %83, i64 4, i1 true), !dbg !382
  %85 = bitcast i32* %i to i8*, !dbg !382
  call void @__schedule__(i32 80, i32 790, i32 2, i32 0, i8* %85, i32 4), !dbg !382
  %86 = load i32, i32* %i, align 4, !dbg !382
  %87 = icmp eq i8* null, %84, !dbg !382
  br i1 %87, label %for.inc.split.split, label %for.inc.split, !dbg !382

for.inc.split:                                    ; preds = %for.inc
  %88 = call i8* @_sym_build_integer(i64 1, i8 32), !dbg !382
  %89 = call i8* @_sym_build_add(i8* %84, i8* %88), !dbg !382
  br label %for.inc.split.split, !dbg !382

for.inc.split.split:                              ; preds = %for.inc.split, %for.inc
  %90 = phi i8* [ null, %for.inc ], [ %89, %for.inc.split ], !dbg !382
  %inc5 = add nsw i32 %86, 1, !dbg !382
  %91 = ptrtoint i32* %i to i64, !dbg !382
  call void @_sym_write_memory(i64 %91, i64 4, i8* %90, i1 true), !dbg !382
  %92 = bitcast i32* %i to i8*, !dbg !382
  call void @__schedule__(i32 81, i32 790, i32 2, i32 1, i8* %92, i32 4), !dbg !382
  store i32 %inc5, i32* %i, align 4, !dbg !382
  br label %for.cond, !dbg !383, !llvm.loop !384

for.end:                                          ; preds = %for.cond.split.split.split.split
  call void @_sym_notify_basic_block(i64 93690432), !dbg !386
  %93 = call i8* @_sym_read_memory(i64 ptrtoint (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 4) to i64), i64 4, i1 true), !dbg !386
  call void @__schedule__(i32 82, i32 794, i32 2, i32 0, i8* bitcast (i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 4) to i8*), i32 4), !dbg !386
  %94 = load i32, i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 4), align 16, !dbg !386
  %95 = icmp eq i8* null, %93, !dbg !387
  br i1 %95, label %for.end.split.split, label %for.end.split, !dbg !387

for.end.split:                                    ; preds = %for.end
  %96 = call i8* @_sym_build_integer(i64 10, i8 32), !dbg !387
  %97 = call i8* @_sym_build_sub(i8* %93, i8* %96), !dbg !387
  br label %for.end.split.split, !dbg !387

for.end.split.split:                              ; preds = %for.end.split, %for.end
  %98 = phi i8* [ null, %for.end ], [ %97, %for.end.split ], !dbg !387
  %sub = sub nsw i32 %94, 10, !dbg !387
  %99 = ptrtoint i32* %mininum to i64, !dbg !388
  call void @_sym_write_memory(i64 %99, i64 4, i8* %98, i1 true), !dbg !388
  %100 = bitcast i32* %mininum to i8*, !dbg !388
  call void @__schedule__(i32 83, i32 794, i32 2, i32 1, i8* %100, i32 4), !dbg !388
  store i32 %sub, i32* %mininum, align 4, !dbg !388
  %101 = call i8* @_sym_read_memory(i64 ptrtoint ([10000 x i32]* @test_global_array to i64), i64 4, i1 true), !dbg !389
  call void @__schedule__(i32 84, i32 795, i32 2, i32 0, i8* bitcast ([10000 x i32]* @test_global_array to i8*), i32 4), !dbg !389
  %102 = load i32, i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @test_global_array, i64 0, i64 0), align 16, !dbg !389
  %103 = icmp eq i8* null, %101, !dbg !390
  br i1 %103, label %for.end.split.split.split.split, label %for.end.split.split.split, !dbg !390

for.end.split.split.split:                        ; preds = %for.end.split.split
  %104 = call i8* @_sym_build_integer(i64 10, i8 32), !dbg !390
  %105 = call i8* @_sym_build_add(i8* %101, i8* %104), !dbg !390
  br label %for.end.split.split.split.split, !dbg !390

for.end.split.split.split.split:                  ; preds = %for.end.split.split.split, %for.end.split.split
  %106 = phi i8* [ null, %for.end.split.split ], [ %105, %for.end.split.split.split ], !dbg !390
  %add = add nsw i32 %102, 10, !dbg !390
  %107 = ptrtoint i32* %maxnum to i64, !dbg !391
  call void @_sym_write_memory(i64 %107, i64 4, i8* %106, i1 true), !dbg !391
  %108 = bitcast i32* %maxnum to i8*, !dbg !391
  call void @__schedule__(i32 85, i32 795, i32 2, i32 1, i8* %108, i32 4), !dbg !391
  store i32 %add, i32* %maxnum, align 4, !dbg !391
  call void @__schedule__(i32 -1, i32 798, i32 2, i32 3, i8* null, i32 -1), !dbg !392
  ret void, !dbg !392
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__custom_init__() #0 !dbg !393 {
entry:
  call void @_sym_notify_basic_block(i64 93689168), !dbg !394
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition1 to i64), i64 4, i8* null, i1 true), !dbg !394
  store i32 1, i32* @test_global_condition1, align 4, !dbg !394
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition2 to i64), i64 4, i8* null, i1 true), !dbg !395
  store i32 1, i32* @test_global_condition2, align 4, !dbg !395
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition3 to i64), i64 4, i8* null, i1 true), !dbg !396
  store i32 1, i32* @test_global_condition3, align 4, !dbg !396
  call void @_sym_write_memory(i64 ptrtoint (i32* @test_global_condition4 to i64), i64 4, i8* null, i1 true), !dbg !397
  store i32 1, i32* @test_global_condition4, align 4, !dbg !397
  call void @_sym_write_memory(i64 ptrtoint (i8* @tco_expect_close to i64), i64 1, i8* null, i1 true), !dbg !398
  store i8 0, i8* @tco_expect_close, align 1, !dbg !398
  ret void, !dbg !399
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @original_main() #0 !dbg !400 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 1, i32* @test_global_condition1, align 4, !dbg !403
  store i32 1, i32* @test_global_condition2, align 4, !dbg !404
  store i32 1, i32* @test_global_condition3, align 4, !dbg !405
  store i32 1, i32* @test_global_condition4, align 4, !dbg !406
  store i8 0, i8* @tco_expect_close, align 1, !dbg !407
  ret i32 0, !dbg !408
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
  store i8 0, i8* @tco1_rld, align 1
  store i32 0, i32* @tco_lock, align 4
  store i64 0, i64* @timer_alive, align 8
  store i8 0, i8* @tco_expect_close, align 1
  store i8 0, i8* @tco_write_buf, align 1
  store i32 0, i32* @test_global_condition1, align 4
  store i32 0, i32* @test_global_var1, align 4
  store i32 0, i32* @test_global_condition2, align 4
  store i32 0, i32* @test_global_var2, align 4
  store i32 0, i32* @cnt1, align 4
  store i32 0, i32* @test_global_condition3, align 4
  store i32 0, i32* @cnt2, align 4
  store i32 0, i32* @test_global_condition4, align 4
  store [10000 x i32] zeroinitializer, [10000 x i32]* @test_global_array, align 4
  store i32 0, i32* @cnt3, align 4
  store i32 0, i32* @ACPIBASE, align 4
  store i32 0, i32* @tco1_cnt_b0, align 4
  store i32 0, i32* @tco1_cnt_b1, align 4
  store i32 0, i32* @tco1_cnt_b2, align 4
  store i32 0, i32* @tco1_cnt_b3, align 4
  store i32 0, i32* @tco1_cnt_b4, align 4
  store i32 0, i32* @tco1_cnt_b5, align 4
  store i32 0, i32* @tco1_cnt_b6, align 4
  store i32 0, i32* @tco1_cnt_b7, align 4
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
!llvm.module.flags = !{!65, !66, !67}
!llvm.ident = !{!68}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "heartbeat", scope: !2, file: !3, line: 180, type: !8, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 12.0.1", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "i8xx_tco_1.c", directory: "/home/zihe/Desktop/DD4IDP/experiment/test_dir_8/realworld_AV_NI/i8xx_tco_1")
!4 = !{}
!5 = !{!0, !6, !9, !12, !14, !17, !20, !22, !24, !26, !28, !30, !32, !34, !36, !38, !40, !42, !44, !46, !51, !53, !55, !57, !59, !61, !63}
!6 = !DIGlobalVariableExpression(var: !7, expr: !DIExpression())
!7 = distinct !DIGlobalVariable(name: "nowayout", scope: !2, file: !3, line: 188, type: !8, isLocal: false, isDefinition: true)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "ACPIBASE", scope: !2, file: !3, line: 112, type: !11, isLocal: false, isDefinition: true)
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(name: "tco_lock", scope: !2, file: !3, line: 115, type: !8, isLocal: false, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(name: "timer_alive", scope: !2, file: !3, line: 116, type: !16, isLocal: false, isDefinition: true)
!16 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "tco_expect_close", scope: !2, file: !3, line: 117, type: !19, isLocal: false, isDefinition: true)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(name: "tco_write_buf", scope: !2, file: !3, line: 122, type: !19, isLocal: false, isDefinition: true)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(name: "tco1_rld", scope: !2, file: !3, line: 125, type: !19, isLocal: false, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "tco1_cnt_b0", scope: !2, file: !3, line: 169, type: !8, isLocal: false, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(name: "tco1_cnt_b1", scope: !2, file: !3, line: 170, type: !8, isLocal: false, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(name: "tco1_cnt_b2", scope: !2, file: !3, line: 171, type: !8, isLocal: false, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(name: "tco1_cnt_b3", scope: !2, file: !3, line: 172, type: !8, isLocal: false, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(name: "tco1_cnt_b4", scope: !2, file: !3, line: 173, type: !8, isLocal: false, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "tco1_cnt_b5", scope: !2, file: !3, line: 174, type: !8, isLocal: false, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "tco1_cnt_b6", scope: !2, file: !3, line: 175, type: !8, isLocal: false, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "tco1_cnt_b7", scope: !2, file: !3, line: 176, type: !8, isLocal: false, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "cnt1", scope: !2, file: !3, line: 731, type: !8, isLocal: false, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "cnt2", scope: !2, file: !3, line: 731, type: !8, isLocal: false, isDefinition: true)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "cnt3", scope: !2, file: !3, line: 731, type: !8, isLocal: false, isDefinition: true)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(name: "test_global_array", scope: !2, file: !3, line: 732, type: !48, isLocal: false, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 320000, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 10000)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "test_global_var1", scope: !2, file: !3, line: 733, type: !8, isLocal: false, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(name: "test_global_var2", scope: !2, file: !3, line: 734, type: !8, isLocal: false, isDefinition: true)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "test_global_var3", scope: !2, file: !3, line: 735, type: !8, isLocal: false, isDefinition: true)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(name: "test_global_condition1", scope: !2, file: !3, line: 736, type: !8, isLocal: false, isDefinition: true)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(name: "test_global_condition2", scope: !2, file: !3, line: 737, type: !8, isLocal: false, isDefinition: true)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "test_global_condition3", scope: !2, file: !3, line: 738, type: !8, isLocal: false, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(name: "test_global_condition4", scope: !2, file: !3, line: 739, type: !8, isLocal: false, isDefinition: true)
!65 = !{i32 7, !"Dwarf Version", i32 4}
!66 = !{i32 2, !"Debug Info Version", i32 3}
!67 = !{i32 1, !"wchar_size", i32 4}
!68 = !{!"clang version 12.0.1"}
!69 = distinct !DISubprogram(name: "spin_lock", scope: !3, file: !3, line: 138, type: !70, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!70 = !DISubroutineType(types: !71)
!71 = !{null, !8}
!72 = !DILocalVariable(name: "l", arg: 1, scope: !69, file: !3, line: 138, type: !8)
!73 = !DILocation(line: 138, column: 20, scope: !69)
!74 = !DILocation(line: 139, column: 2, scope: !69)
!75 = !DILocation(line: 140, column: 3, scope: !76)
!76 = distinct !DILexicalBlock(scope: !69, file: !3, line: 139, column: 5)
!77 = !DILocation(line: 140, column: 10, scope: !76)
!78 = distinct !{!78, !75, !79, !80}
!79 = !DILocation(line: 140, column: 28, scope: !76)
!80 = !{!"llvm.loop.mustprogress"}
!81 = !DILocation(line: 141, column: 2, scope: !76)
!82 = !DILocation(line: 142, column: 1, scope: !69)
!83 = distinct !DISubprogram(name: "spin_unlock", scope: !3, file: !3, line: 145, type: !70, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!84 = !DILocalVariable(name: "l", arg: 1, scope: !83, file: !3, line: 145, type: !8)
!85 = !DILocation(line: 145, column: 22, scope: !83)
!86 = !DILocation(line: 146, column: 3, scope: !83)
!87 = !DILocation(line: 147, column: 7, scope: !88)
!88 = distinct !DILexicalBlock(scope: !83, file: !3, line: 146, column: 6)
!89 = !DILocation(line: 148, column: 3, scope: !88)
!90 = !DILocation(line: 149, column: 1, scope: !83)
!91 = distinct !DISubprogram(name: "outb", scope: !3, file: !3, line: 152, type: !92, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!92 = !DISubroutineType(types: !93)
!93 = !{null, !8, !8}
!94 = !DILocalVariable(name: "v", arg: 1, scope: !91, file: !3, line: 152, type: !8)
!95 = !DILocation(line: 152, column: 15, scope: !91)
!96 = !DILocalVariable(name: "l", arg: 2, scope: !91, file: !3, line: 152, type: !8)
!97 = !DILocation(line: 152, column: 22, scope: !91)
!98 = !DILocation(line: 153, column: 3, scope: !91)
!99 = !DILocation(line: 154, column: 9, scope: !100)
!100 = distinct !DILexicalBlock(scope: !91, file: !3, line: 153, column: 6)
!101 = !DILocation(line: 154, column: 7, scope: !100)
!102 = !DILocation(line: 155, column: 3, scope: !100)
!103 = !DILocation(line: 156, column: 1, scope: !91)
!104 = distinct !DISubprogram(name: "clear_bit", scope: !3, file: !3, line: 163, type: !92, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!105 = !DILocalVariable(name: "unused", arg: 1, scope: !104, file: !3, line: 163, type: !8)
!106 = !DILocation(line: 163, column: 20, scope: !104)
!107 = !DILocalVariable(name: "v", arg: 2, scope: !104, file: !3, line: 163, type: !8)
!108 = !DILocation(line: 163, column: 32, scope: !104)
!109 = !DILocation(line: 164, column: 3, scope: !104)
!110 = !DILocation(line: 165, column: 7, scope: !111)
!111 = distinct !DILexicalBlock(scope: !104, file: !3, line: 164, column: 6)
!112 = !DILocation(line: 166, column: 3, scope: !111)
!113 = !DILocation(line: 167, column: 1, scope: !104)
!114 = distinct !DISubprogram(name: "seconds_to_ticks", scope: !3, file: !3, line: 195, type: !115, scopeLine: 196, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!115 = !DISubroutineType(types: !116)
!116 = !{!117, !8}
!117 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!118 = !DILocalVariable(name: "seconds", arg: 1, scope: !114, file: !3, line: 195, type: !8)
!119 = !DILocation(line: 195, column: 36, scope: !114)
!120 = !DILocation(line: 199, column: 10, scope: !114)
!121 = !DILocation(line: 199, column: 18, scope: !114)
!122 = !DILocation(line: 199, column: 24, scope: !114)
!123 = !DILocation(line: 199, column: 9, scope: !114)
!124 = !DILocation(line: 199, column: 2, scope: !114)
!125 = distinct !DISubprogram(name: "tco_timer_keepalive", scope: !3, file: !3, line: 275, type: !126, scopeLine: 275, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!126 = !DISubroutineType(types: !127)
!127 = !{null}
!128 = !DILocation(line: 276, column: 3, scope: !125)
!129 = !DILocation(line: 279, column: 16, scope: !130)
!130 = distinct !DILexicalBlock(scope: !125, file: !3, line: 276, column: 6)
!131 = !DILocation(line: 279, column: 5, scope: !130)
!132 = !DILocation(line: 281, column: 3, scope: !130)
!133 = !DILocation(line: 282, column: 1, scope: !125)
!134 = distinct !DISubprogram(name: "tco_timer_set_heartbeat", scope: !3, file: !3, line: 283, type: !135, scopeLine: 284, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!135 = !DISubroutineType(types: !136)
!136 = !{!8, !8}
!137 = !DILocalVariable(name: "t", arg: 1, scope: !134, file: !3, line: 283, type: !8)
!138 = !DILocation(line: 283, column: 33, scope: !134)
!139 = !DILocalVariable(name: "val", scope: !134, file: !3, line: 285, type: !117)
!140 = !DILocation(line: 285, column: 16, scope: !134)
!141 = !DILocalVariable(name: "tmrval", scope: !134, file: !3, line: 286, type: !117)
!142 = !DILocation(line: 286, column: 16, scope: !134)
!143 = !DILocation(line: 288, column: 28, scope: !134)
!144 = !DILocation(line: 288, column: 11, scope: !134)
!145 = !DILocation(line: 288, column: 9, scope: !134)
!146 = !DILocation(line: 291, column: 6, scope: !147)
!147 = distinct !DILexicalBlock(scope: !134, file: !3, line: 291, column: 6)
!148 = !DILocation(line: 291, column: 13, scope: !147)
!149 = !DILocation(line: 291, column: 20, scope: !147)
!150 = !DILocation(line: 291, column: 23, scope: !147)
!151 = !DILocation(line: 291, column: 30, scope: !147)
!152 = !DILocation(line: 291, column: 6, scope: !134)
!153 = !DILocation(line: 292, column: 3, scope: !147)
!154 = !DILocation(line: 295, column: 12, scope: !134)
!155 = !DILocation(line: 295, column: 2, scope: !134)
!156 = !DILocation(line: 296, column: 6, scope: !134)
!157 = !DILocation(line: 297, column: 6, scope: !134)
!158 = !DILocation(line: 298, column: 9, scope: !134)
!159 = !DILocation(line: 298, column: 6, scope: !134)
!160 = !DILocation(line: 301, column: 6, scope: !134)
!161 = !DILocation(line: 302, column: 14, scope: !134)
!162 = !DILocation(line: 302, column: 2, scope: !134)
!163 = !DILocation(line: 304, column: 7, scope: !164)
!164 = distinct !DILexicalBlock(scope: !134, file: !3, line: 304, column: 6)
!165 = !DILocation(line: 304, column: 11, scope: !164)
!166 = !DILocation(line: 304, column: 22, scope: !164)
!167 = !DILocation(line: 304, column: 19, scope: !164)
!168 = !DILocation(line: 304, column: 6, scope: !134)
!169 = !DILocation(line: 305, column: 3, scope: !164)
!170 = !DILocation(line: 307, column: 14, scope: !134)
!171 = !DILocation(line: 307, column: 12, scope: !134)
!172 = !DILocation(line: 308, column: 2, scope: !134)
!173 = !DILocation(line: 309, column: 1, scope: !134)
!174 = distinct !DISubprogram(name: "i8xx_tco_release", scope: !3, file: !3, line: 367, type: !126, scopeLine: 367, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!175 = !DILocation(line: 368, column: 3, scope: !174)
!176 = !DILocation(line: 379, column: 18, scope: !177)
!177 = distinct !DILexicalBlock(scope: !174, file: !3, line: 368, column: 6)
!178 = !DILocation(line: 379, column: 5, scope: !177)
!179 = !DILocation(line: 380, column: 22, scope: !177)
!180 = !DILocation(line: 381, column: 3, scope: !177)
!181 = !DILocation(line: 383, column: 1, scope: !174)
!182 = distinct !DISubprogram(name: "i8xx_tco_write", scope: !3, file: !3, line: 421, type: !70, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!183 = !DILocalVariable(name: "len", arg: 1, scope: !182, file: !3, line: 421, type: !8)
!184 = !DILocation(line: 421, column: 25, scope: !182)
!185 = !DILocation(line: 422, column: 3, scope: !182)
!186 = !DILocation(line: 423, column: 9, scope: !187)
!187 = distinct !DILexicalBlock(scope: !188, file: !3, line: 423, column: 9)
!188 = distinct !DILexicalBlock(scope: !182, file: !3, line: 422, column: 6)
!189 = !DILocation(line: 423, column: 9, scope: !188)
!190 = !DILocation(line: 424, column: 12, scope: !191)
!191 = distinct !DILexicalBlock(scope: !192, file: !3, line: 424, column: 11)
!192 = distinct !DILexicalBlock(scope: !187, file: !3, line: 423, column: 14)
!193 = !DILocation(line: 424, column: 11, scope: !192)
!194 = !DILocation(line: 427, column: 26, scope: !195)
!195 = distinct !DILexicalBlock(scope: !191, file: !3, line: 424, column: 22)
!196 = !DILocation(line: 429, column: 13, scope: !197)
!197 = distinct !DILexicalBlock(scope: !195, file: !3, line: 429, column: 13)
!198 = !DILocation(line: 429, column: 27, scope: !197)
!199 = !DILocation(line: 429, column: 13, scope: !195)
!200 = !DILocation(line: 430, column: 28, scope: !201)
!201 = distinct !DILexicalBlock(scope: !197, file: !3, line: 429, column: 35)
!202 = !DILocation(line: 431, column: 9, scope: !201)
!203 = !DILocation(line: 432, column: 7, scope: !195)
!204 = !DILocation(line: 433, column: 5, scope: !192)
!205 = !DILocation(line: 434, column: 6, scope: !188)
!206 = !DILocation(line: 435, column: 3, scope: !188)
!207 = !DILocation(line: 437, column: 1, scope: !182)
!208 = distinct !DISubprogram(name: "JudgeCondi", scope: !3, file: !3, line: 743, type: !126, scopeLine: 743, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!209 = !DILocalVariable(name: "reader1", scope: !208, file: !3, line: 744, type: !8)
!210 = !DILocation(line: 744, column: 7, scope: !208)
!211 = !DILocalVariable(name: "reader2", scope: !208, file: !3, line: 744, type: !8)
!212 = !DILocation(line: 744, column: 16, scope: !208)
!213 = !DILocalVariable(name: "reader3", scope: !208, file: !3, line: 745, type: !8)
!214 = !DILocation(line: 745, column: 7, scope: !208)
!215 = !DILocalVariable(name: "reader4", scope: !208, file: !3, line: 745, type: !8)
!216 = !DILocation(line: 745, column: 16, scope: !208)
!217 = !DILocation(line: 747, column: 7, scope: !218)
!218 = distinct !DILexicalBlock(scope: !208, file: !3, line: 747, column: 7)
!219 = !DILocation(line: 747, column: 30, scope: !218)
!220 = !DILocation(line: 747, column: 7, scope: !208)
!221 = !DILocation(line: 747, column: 46, scope: !218)
!222 = !DILocation(line: 747, column: 44, scope: !218)
!223 = !DILocation(line: 747, column: 36, scope: !218)
!224 = !DILocation(line: 748, column: 7, scope: !225)
!225 = distinct !DILexicalBlock(scope: !208, file: !3, line: 748, column: 7)
!226 = !DILocation(line: 748, column: 30, scope: !225)
!227 = !DILocation(line: 748, column: 7, scope: !208)
!228 = !DILocation(line: 748, column: 46, scope: !225)
!229 = !DILocation(line: 748, column: 44, scope: !225)
!230 = !DILocation(line: 748, column: 36, scope: !225)
!231 = !DILocation(line: 750, column: 13, scope: !208)
!232 = !DILocation(line: 750, column: 11, scope: !208)
!233 = !DILocation(line: 751, column: 13, scope: !208)
!234 = !DILocation(line: 751, column: 11, scope: !208)
!235 = !DILocation(line: 752, column: 1, scope: !208)
!236 = distinct !DISubprogram(name: "closer2", scope: !3, file: !3, line: 755, type: !126, scopeLine: 755, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!237 = !DILocation(line: 757, column: 23, scope: !236)
!238 = !DILocation(line: 423, column: 9, scope: !187, inlinedAt: !239)
!239 = distinct !DILocation(line: 758, column: 9, scope: !236)
!240 = !DILocation(line: 423, column: 9, scope: !188, inlinedAt: !239)
!241 = !DILocation(line: 424, column: 12, scope: !191, inlinedAt: !239)
!242 = !DILocation(line: 424, column: 11, scope: !192, inlinedAt: !239)
!243 = !DILocation(line: 427, column: 26, scope: !195, inlinedAt: !239)
!244 = !DILocation(line: 429, column: 13, scope: !197, inlinedAt: !239)
!245 = !DILocation(line: 429, column: 27, scope: !197, inlinedAt: !239)
!246 = !DILocation(line: 429, column: 13, scope: !195, inlinedAt: !239)
!247 = !DILocation(line: 430, column: 28, scope: !201, inlinedAt: !239)
!248 = !DILocation(line: 431, column: 9, scope: !201, inlinedAt: !239)
!249 = !DILocation(line: 432, column: 7, scope: !195, inlinedAt: !239)
!250 = !DILocation(line: 433, column: 5, scope: !192, inlinedAt: !239)
!251 = !DILocation(line: 279, column: 16, scope: !130, inlinedAt: !252)
!252 = distinct !DILocation(line: 434, column: 6, scope: !188, inlinedAt: !239)
!253 = !DILocation(line: 154, column: 9, scope: !100, inlinedAt: !254)
!254 = distinct !DILocation(line: 279, column: 5, scope: !130, inlinedAt: !252)
!255 = !DILocation(line: 154, column: 7, scope: !100, inlinedAt: !254)
!256 = !DILocation(line: 156, column: 1, scope: !91, inlinedAt: !254)
!257 = !DILocation(line: 437, column: 1, scope: !182, inlinedAt: !239)
!258 = !DILocation(line: 759, column: 26, scope: !236)
!259 = !DILocation(line: 760, column: 7, scope: !260)
!260 = distinct !DILexicalBlock(scope: !236, file: !3, line: 760, column: 7)
!261 = !DILocation(line: 760, column: 24, scope: !260)
!262 = !DILocation(line: 760, column: 7, scope: !236)
!263 = !DILocation(line: 744, column: 7, scope: !208, inlinedAt: !264)
!264 = distinct !DILocation(line: 761, column: 7, scope: !265)
!265 = distinct !DILexicalBlock(scope: !260, file: !3, line: 760, column: 30)
!266 = !DILocation(line: 747, column: 7, scope: !218, inlinedAt: !264)
!267 = !DILocation(line: 747, column: 30, scope: !218, inlinedAt: !264)
!268 = !DILocation(line: 747, column: 7, scope: !208, inlinedAt: !264)
!269 = !DILocation(line: 747, column: 46, scope: !218, inlinedAt: !264)
!270 = !DILocation(line: 747, column: 44, scope: !218, inlinedAt: !264)
!271 = !DILocation(line: 747, column: 36, scope: !218, inlinedAt: !264)
!272 = !DILocation(line: 748, column: 7, scope: !225, inlinedAt: !264)
!273 = !DILocation(line: 748, column: 30, scope: !225, inlinedAt: !264)
!274 = !DILocation(line: 748, column: 7, scope: !208, inlinedAt: !264)
!275 = !DILocation(line: 748, column: 46, scope: !225, inlinedAt: !264)
!276 = !DILocation(line: 748, column: 44, scope: !225, inlinedAt: !264)
!277 = !DILocation(line: 748, column: 36, scope: !225, inlinedAt: !264)
!278 = !DILocation(line: 750, column: 13, scope: !208, inlinedAt: !264)
!279 = !DILocation(line: 750, column: 11, scope: !208, inlinedAt: !264)
!280 = !DILocation(line: 751, column: 13, scope: !208, inlinedAt: !264)
!281 = !DILocation(line: 751, column: 11, scope: !208, inlinedAt: !264)
!282 = !DILocation(line: 752, column: 1, scope: !208, inlinedAt: !264)
!283 = !DILocation(line: 762, column: 4, scope: !265)
!284 = !DILocation(line: 379, column: 18, scope: !177, inlinedAt: !285)
!285 = distinct !DILocation(line: 763, column: 9, scope: !236)
!286 = !DILocation(line: 165, column: 7, scope: !111, inlinedAt: !287)
!287 = distinct !DILocation(line: 379, column: 5, scope: !177, inlinedAt: !285)
!288 = !DILocation(line: 167, column: 1, scope: !104, inlinedAt: !287)
!289 = !DILocation(line: 380, column: 22, scope: !177, inlinedAt: !285)
!290 = !DILocation(line: 764, column: 13, scope: !236)
!291 = !DILocation(line: 766, column: 1, scope: !236)
!292 = distinct !DISubprogram(name: "closer1", scope: !3, file: !3, line: 768, type: !126, scopeLine: 768, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!293 = !DILocation(line: 770, column: 7, scope: !294)
!294 = distinct !DILexicalBlock(scope: !292, file: !3, line: 770, column: 7)
!295 = !DILocation(line: 770, column: 30, scope: !294)
!296 = !DILocation(line: 770, column: 7, scope: !292)
!297 = !DILocation(line: 771, column: 20, scope: !298)
!298 = distinct !DILexicalBlock(scope: !294, file: !3, line: 770, column: 35)
!299 = !DILocation(line: 772, column: 4, scope: !298)
!300 = !DILocation(line: 773, column: 20, scope: !301)
!301 = distinct !DILexicalBlock(scope: !294, file: !3, line: 772, column: 9)
!302 = !DILocation(line: 775, column: 23, scope: !292)
!303 = !DILocation(line: 423, column: 9, scope: !187, inlinedAt: !304)
!304 = distinct !DILocation(line: 776, column: 9, scope: !292)
!305 = !DILocation(line: 423, column: 9, scope: !188, inlinedAt: !304)
!306 = !DILocation(line: 424, column: 12, scope: !191, inlinedAt: !304)
!307 = !DILocation(line: 424, column: 11, scope: !192, inlinedAt: !304)
!308 = !DILocation(line: 427, column: 26, scope: !195, inlinedAt: !304)
!309 = !DILocation(line: 429, column: 13, scope: !197, inlinedAt: !304)
!310 = !DILocation(line: 429, column: 27, scope: !197, inlinedAt: !304)
!311 = !DILocation(line: 429, column: 13, scope: !195, inlinedAt: !304)
!312 = !DILocation(line: 430, column: 28, scope: !201, inlinedAt: !304)
!313 = !DILocation(line: 431, column: 9, scope: !201, inlinedAt: !304)
!314 = !DILocation(line: 432, column: 7, scope: !195, inlinedAt: !304)
!315 = !DILocation(line: 433, column: 5, scope: !192, inlinedAt: !304)
!316 = !DILocation(line: 279, column: 16, scope: !130, inlinedAt: !317)
!317 = distinct !DILocation(line: 434, column: 6, scope: !188, inlinedAt: !304)
!318 = !DILocation(line: 154, column: 9, scope: !100, inlinedAt: !319)
!319 = distinct !DILocation(line: 279, column: 5, scope: !130, inlinedAt: !317)
!320 = !DILocation(line: 154, column: 7, scope: !100, inlinedAt: !319)
!321 = !DILocation(line: 156, column: 1, scope: !91, inlinedAt: !319)
!322 = !DILocation(line: 437, column: 1, scope: !182, inlinedAt: !304)
!323 = !DILocation(line: 777, column: 26, scope: !292)
!324 = !DILocation(line: 379, column: 18, scope: !177, inlinedAt: !325)
!325 = distinct !DILocation(line: 778, column: 9, scope: !292)
!326 = !DILocation(line: 165, column: 7, scope: !111, inlinedAt: !327)
!327 = distinct !DILocation(line: 379, column: 5, scope: !177, inlinedAt: !325)
!328 = !DILocation(line: 167, column: 1, scope: !104, inlinedAt: !327)
!329 = !DILocation(line: 380, column: 22, scope: !177, inlinedAt: !325)
!330 = !DILocation(line: 779, column: 13, scope: !292)
!331 = !DILocation(line: 780, column: 7, scope: !332)
!332 = distinct !DILexicalBlock(scope: !292, file: !3, line: 780, column: 7)
!333 = !DILocation(line: 780, column: 30, scope: !332)
!334 = !DILocation(line: 780, column: 7, scope: !292)
!335 = !DILocation(line: 780, column: 59, scope: !332)
!336 = !DILocation(line: 780, column: 35, scope: !332)
!337 = !DILocation(line: 782, column: 1, scope: !292)
!338 = distinct !DISubprogram(name: "writer1", scope: !3, file: !3, line: 784, type: !126, scopeLine: 784, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!339 = !DILocation(line: 423, column: 9, scope: !187, inlinedAt: !340)
!340 = distinct !DILocation(line: 786, column: 9, scope: !338)
!341 = !DILocation(line: 423, column: 9, scope: !188, inlinedAt: !340)
!342 = !DILocation(line: 424, column: 12, scope: !191, inlinedAt: !340)
!343 = !DILocation(line: 424, column: 11, scope: !192, inlinedAt: !340)
!344 = !DILocation(line: 427, column: 26, scope: !195, inlinedAt: !340)
!345 = !DILocation(line: 429, column: 13, scope: !197, inlinedAt: !340)
!346 = !DILocation(line: 429, column: 27, scope: !197, inlinedAt: !340)
!347 = !DILocation(line: 429, column: 13, scope: !195, inlinedAt: !340)
!348 = !DILocation(line: 430, column: 28, scope: !201, inlinedAt: !340)
!349 = !DILocation(line: 431, column: 9, scope: !201, inlinedAt: !340)
!350 = !DILocation(line: 432, column: 7, scope: !195, inlinedAt: !340)
!351 = !DILocation(line: 433, column: 5, scope: !192, inlinedAt: !340)
!352 = !DILocation(line: 279, column: 16, scope: !130, inlinedAt: !353)
!353 = distinct !DILocation(line: 434, column: 6, scope: !188, inlinedAt: !340)
!354 = !DILocation(line: 154, column: 9, scope: !100, inlinedAt: !355)
!355 = distinct !DILocation(line: 279, column: 5, scope: !130, inlinedAt: !353)
!356 = !DILocation(line: 154, column: 7, scope: !100, inlinedAt: !355)
!357 = !DILocation(line: 156, column: 1, scope: !91, inlinedAt: !355)
!358 = !DILocation(line: 437, column: 1, scope: !182, inlinedAt: !340)
!359 = !DILocation(line: 787, column: 13, scope: !338)
!360 = !DILocation(line: 788, column: 8, scope: !338)
!361 = !DILocation(line: 790, column: 15, scope: !362)
!362 = distinct !DILexicalBlock(scope: !338, file: !3, line: 790, column: 8)
!363 = !DILocation(line: 790, column: 13, scope: !362)
!364 = !DILocation(line: 790, column: 20, scope: !365)
!365 = distinct !DILexicalBlock(scope: !362, file: !3, line: 790, column: 8)
!366 = !DILocation(line: 790, column: 22, scope: !365)
!367 = !DILocation(line: 790, column: 8, scope: !362)
!368 = !DILocation(line: 791, column: 14, scope: !369)
!369 = distinct !DILexicalBlock(scope: !370, file: !3, line: 791, column: 14)
!370 = distinct !DILexicalBlock(scope: !365, file: !3, line: 790, column: 32)
!371 = !DILocation(line: 791, column: 16, scope: !369)
!372 = !DILocation(line: 791, column: 14, scope: !370)
!373 = !DILocation(line: 791, column: 43, scope: !369)
!374 = !DILocation(line: 791, column: 22, scope: !369)
!375 = !DILocation(line: 792, column: 14, scope: !376)
!376 = distinct !DILexicalBlock(scope: !370, file: !3, line: 792, column: 14)
!377 = !DILocation(line: 792, column: 16, scope: !376)
!378 = !DILocation(line: 792, column: 14, scope: !370)
!379 = !DILocation(line: 792, column: 47, scope: !376)
!380 = !DILocation(line: 792, column: 26, scope: !376)
!381 = !DILocation(line: 793, column: 9, scope: !370)
!382 = !DILocation(line: 790, column: 28, scope: !365)
!383 = !DILocation(line: 790, column: 8, scope: !365)
!384 = distinct !{!384, !367, !385, !80}
!385 = !DILocation(line: 793, column: 9, scope: !362)
!386 = !DILocation(line: 794, column: 17, scope: !338)
!387 = !DILocation(line: 794, column: 38, scope: !338)
!388 = !DILocation(line: 794, column: 15, scope: !338)
!389 = !DILocation(line: 795, column: 16, scope: !338)
!390 = !DILocation(line: 795, column: 37, scope: !338)
!391 = !DILocation(line: 795, column: 14, scope: !338)
!392 = !DILocation(line: 798, column: 1, scope: !338)
!393 = distinct !DISubprogram(name: "__custom_init__", scope: !3, file: !3, line: 799, type: !126, scopeLine: 799, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!394 = !DILocation(line: 800, column: 28, scope: !393)
!395 = !DILocation(line: 801, column: 28, scope: !393)
!396 = !DILocation(line: 802, column: 28, scope: !393)
!397 = !DILocation(line: 803, column: 28, scope: !393)
!398 = !DILocation(line: 804, column: 22, scope: !393)
!399 = !DILocation(line: 805, column: 1, scope: !393)
!400 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 807, type: !401, scopeLine: 807, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!401 = !DISubroutineType(types: !402)
!402 = !{!8}
!403 = !DILocation(line: 809, column: 28, scope: !400)
!404 = !DILocation(line: 810, column: 28, scope: !400)
!405 = !DILocation(line: 811, column: 28, scope: !400)
!406 = !DILocation(line: 812, column: 28, scope: !400)
!407 = !DILocation(line: 813, column: 22, scope: !400)
!408 = !DILocation(line: 815, column: 3, scope: !400)
