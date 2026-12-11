
#import "QYCLA_KeyValueObserver.h"


#import "QYCLA_KeyValueObserver.h"

@interface QYCLA_KeyValueObserver ()
@property (nonatomic, weak) id qyParm_observedObject;
@property (nonatomic, copy) NSString* keyPath;
@property (nonatomic, assign) BOOL qyParm_shouldObserver;
@end

@implementation QYCLA_KeyValueObserver

- (id)initWithObject:(id)object keyPath:(NSString*)keyPath target:(id)target selector:(SEL)selector options:(NSKeyValueObservingOptions)options;
{
    if (object == nil) {
        return nil;
    }
    NSParameterAssert(target != nil);
    NSParameterAssert([target respondsToSelector:selector]);
    self = [super init];
    if (self) {
        _qyParm_shouldObserver = YES;
        self.target = target;
        self.selector = selector;
        self.qyParm_observedObject = object;
        self.keyPath = keyPath;
        [object addObserver:self forKeyPath:keyPath options:options context:(__bridge void *)(self)];
    }
    return self;
}

+ (NSObject *)observeObject:(id)object keyPath:(NSString*)keyPath target:(id)target selector:(SEL)selector __attribute__((warn_unused_result));
{
    return [self observeObject:object keyPath:keyPath target:target selector:selector options:0];
}

+ (NSObject *)observeObject:(id)object keyPath:(NSString*)keyPath target:(id)target selector:(SEL)selector options:(NSKeyValueObservingOptions)options __attribute__((warn_unused_result));
{
    return [[self alloc] initWithObject:object keyPath:keyPath target:target selector:selector options:options];
}

- (void)observeValueForKeyPath:(NSString*)keyPath ofObject:(id)object change:(NSDictionary*)change context:(void*)context
{
    if (context == (__bridge void *)(self)) {
        [self didChange:change];
    }
}

- (void)didChange:(NSDictionary *)change {
    
    if (!self.qyParm_shouldObserver) {
        return;
    }
    
    id strongTarget = self.target;
    
    if ([strongTarget respondsToSelector:self.selector]) {
            [strongTarget performSelector:self.selector withObject:change];
    }
}

- (void)dealloc {
    [self.qyParm_observedObject removeObserver:self forKeyPath:self.keyPath];
}

- (void)unObserver {
    self.qyParm_shouldObserver = NO;
}

@end
