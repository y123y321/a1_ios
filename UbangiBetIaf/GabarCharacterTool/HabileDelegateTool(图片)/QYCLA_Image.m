
#import "QYCLA_Image.h"

static NSString * const kbudn5 = @"QYCLA_ALLImg";
static NSString * const kbudn6 = @"QYCLA_ImgSource";

@implementation QYCLA_Image

+ (NSBundle *)bundle {
    static NSBundle *bundle;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        
        NSString *path = [[NSBundle mainBundle] pathForResource:kbudn5 ofType:@"bundle"];
        
        bundle = [NSBundle bundleWithPath:path];
        
        NSBundle *butnd = [NSBundle bundleWithPath:[bundle pathForResource:kbudn6 ofType:@"bundle"]];

        
        bundle = butnd;
    });
    return bundle;
}

+ (UIImage *)qyFunc_imageNamed:(NSString *)name {
    if (!name) return nil;
    UIImage *image = [[self imageCache] objectForKey:name];
    if (image) return image;
    image = [UIImage imageNamed:name];
    if (!image) return nil;
    [[self imageCache] setObject:image forKey:name];
    return image;
}

+ (YYMemoryCache *)imageCache {
    static YYMemoryCache *cache;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        cache = [YYMemoryCache new];
        cache.shouldRemoveAllObjectsOnMemoryWarning = NO;
        cache.shouldRemoveAllObjectsWhenEnteringBackground = NO;
        cache.name = kHMD("TTXQCLSA_ImgSource");



    });
    return cache;
}
@end
