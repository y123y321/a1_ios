
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SeletModel : NSObject

@property (assign, nonatomic) BOOL isSeleted;
@property (copy, nonatomic) NSString *text;

@property (strong, nonatomic) id model;

@property (strong, nonatomic) id fwb;

@end

NS_ASSUME_NONNULL_END
