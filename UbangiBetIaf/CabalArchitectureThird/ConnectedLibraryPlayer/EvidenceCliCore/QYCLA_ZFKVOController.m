// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFKVOController.h"

@interface ZFKVOEntry : NSObject
@property (nonatomic, weak)   NSObject *qyParm_observer;
@property (nonatomic, strong) NSString *keyPath;

@end

@implementation ZFKVOEntry
@synthesize qyParm_observer;
@synthesize keyPath;

@end

@interface QYCLA_ZFKVOController ()
@property (nonatomic, weak) NSObject *target;
@property (nonatomic, strong) NSMutableArray *qyParm_observerArray;

@end

@implementation QYCLA_ZFKVOController

- (instancetype)initWithTarget:(NSObject *)target {
    self = [super init];
    if (self) {
        _target = target;
        _qyParm_observerArray = [[NSMutableArray alloc] init];
    }
    return self;
}

- (void)safelyAddObserver:(NSObject *)qyParm_observer
               forKeyPath:(NSString *)keyPath
                  options:(NSKeyValueObservingOptions)options
                  context:(void *)context {
    NSObject *target = _target;
    if (target == nil) return;
    
    BOOL removed = [self removeEntryOfObserver:qyParm_observer forKeyPath:keyPath];
    if (removed) {
        kLog(@"duplicated observer");
    }
    
    @try {
        [target addObserver:qyParm_observer
                 forKeyPath:keyPath
                    options:options
                    context:context];
        
        ZFKVOEntry *entry = [[ZFKVOEntry alloc] init];
        entry.qyParm_observer = qyParm_observer;
        entry.keyPath  = keyPath;
        [_qyParm_observerArray addObject:entry];
    } @catch (NSException *e) {
        kLog(@"ZFKVO: failed to add qyParm_observer for %@\n", keyPath);
    }
}

- (void)safelyRemoveObserver:(NSObject *)qyParm_observer
                  forKeyPath:(NSString *)keyPath {
    NSObject *target = _target;
    if (target == nil) return;
    
    BOOL removed = [self removeEntryOfObserver:qyParm_observer forKeyPath:keyPath];
    if (removed) {
        kLog(@"duplicated observer");
    }
    
    @try {
        if (removed) {
            [target removeObserver:qyParm_observer
                        forKeyPath:keyPath];
        }
    } @catch (NSException *e) {
        kLog(@"ZFKVO: failed to remove qyParm_observer for %@\n", keyPath);
    }
}

- (void)safelyRemoveAllObservers {
    __block NSObject *target = _target;
    if (target == nil) return;
    [_qyParm_observerArray enumerateObjectsUsingBlock:^(id obj, NSUInteger idx, BOOL *stop) {
        ZFKVOEntry *entry = obj;
        if (entry == nil) return;
        NSObject *qyParm_observer = entry.qyParm_observer;
        if (qyParm_observer == nil) return;
        @try {
            [target removeObserver:qyParm_observer
                        forKeyPath:entry.keyPath];
        } @catch (NSException *e) {
            kLog(@"ZFKVO: failed to remove qyParm_observer for %@\n", entry.keyPath);
        }
    }];
    
    [_qyParm_observerArray removeAllObjects];
}

- (BOOL)removeEntryOfObserver:(NSObject *)qyParm_observer
                   forKeyPath:(NSString *)keyPath {
    __block NSInteger foundIndex = -1;
    [_qyParm_observerArray enumerateObjectsUsingBlock:^(id obj, NSUInteger idx, BOOL *stop) {
        ZFKVOEntry *entry = (ZFKVOEntry *)obj;
        if (entry.qyParm_observer == qyParm_observer &&
            [entry.keyPath isEqualToString:keyPath]) {
            foundIndex = idx;
            *stop = YES;
        }
    }];
    
    if (foundIndex >= 0) {
        [_qyParm_observerArray removeObjectAtIndex:foundIndex];
        return YES;
    }
    return NO;
}

@end
