
#import "QYCLA_SVGPas.h"


@interface QYCLA_SVGPas()
@property (nonatomic, strong) SVGAParser *qyParm_parser;
@end

@implementation QYCLA_SVGPas


+ (instancetype)sharedInstance {
    static dispatch_once_t onceToken;
    static QYCLA_SVGPas *instance = nil;
    dispatch_once(&onceToken, ^{
        instance = [[super allocWithZone:NULL] init];
    });
    return instance;
}

+ (id)allocWithZone:(struct _NSZone *)zone {
    return [self sharedInstance];
}

-(SVGAParser *)qyParm_parser{
    if (!_qyParm_parser) {
        _qyParm_parser = [SVGAParser new];
    }
    return _qyParm_parser;
}



- (void)play:(NSString *)url completionBlock:(void ( ^ _Nonnull )(SVGAVideoEntity * _Nullable videoItem))completionBlock{
    [self play:url completionBlock:completionBlock failureBlock:^(NSError * _Nullable error) {
    }];
}

- (void)play:(NSString *)url completionBlock:(void ( ^ _Nonnull )(SVGAVideoEntity * _Nullable videoItem))completionBlock
failureBlock:(void ( ^ _Nullable)(NSError * _Nullable error))failureBlock{
    
    NSLog(@"qyParm_MCOSVGABS =====%@",[NSString stringWithFormat:@"%@%@.svga",qyParm_MCOSVGABS,url]);
    [self.qyParm_parser parseWithURL:[NSURL URLWithString:[NSString stringWithFormat:@"%@%@.svga",qyParm_MCOSVGABS,url]] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        if (videoItem != nil) {
            completionBlock(videoItem);
        }
    }  failureBlock:^(NSError * _Nullable error) {
        failureBlock(error);
    }];

}

- (void)parseUrl:(NSString *)url completionBlock:(void (^)(SVGAVideoEntity * _Nullable))completionBlock failureBlock:(void (^)(NSError * _Nullable))failureBlock{
    [self.qyParm_parser parseWithURL:[NSURL URLWithString:url] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        if (videoItem != nil) {
            completionBlock(videoItem);
        }
    } failureBlock:^(NSError * _Nullable error) {
        if (failureBlock) {
            failureBlock(error);
        }
    }];
}

- (void)parseUrl:(NSString *)url completionBlock:(void (^)(SVGAVideoEntity * _Nullable))completionBlock{
    if (!url.isNotBlank) {
        return;
    }
    [self parseUrl:url completionBlock:completionBlock failureBlock:^(NSError * _Nullable error) {
        
    }];
}


- (void)playByName:(NSString *)name completionBlock:(void ( ^ _Nonnull )(SVGAVideoEntity * _Nullable videoItem))completionBlock{
    [self.qyParm_parser parseWithNamed:name inBundle:[QYCLA_Image bundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
        if (videoItem != nil) {
            completionBlock(videoItem);
        }
    }  failureBlock:^(NSError * _Nonnull error) {
       kLog(@"--%@", error);
    }];
}

- (void)playByName2:(NSString *)name completionBlock:(void ( ^ _Nonnull )(SVGAVideoEntity * _Nullable videoItem))completionBlock{
    [self.qyParm_parser parseWithNamed:name inBundle:nil completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
        if (videoItem != nil) {
            completionBlock(videoItem);
        }
    }  failureBlock:^(NSError * _Nonnull error) {
       kLog(@"--%@", error);
    }];
}





@end
