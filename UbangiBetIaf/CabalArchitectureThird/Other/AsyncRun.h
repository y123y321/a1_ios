
typedef void (^NoparamBlock)(void);

/// 异步执行-最低优先级
void AsyncRun(NoparamBlock run);
/// 异步执行-默认优先级
void AsyncDefault(NoparamBlock run);
/// 主线程执行
void AsyncRunInMain(NoparamBlock run);
/// 延时执行-秒
void AsyncRunAfter(NoparamBlock run, CGFloat seconds);
