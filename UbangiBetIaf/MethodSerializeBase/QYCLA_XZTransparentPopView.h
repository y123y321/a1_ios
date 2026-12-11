
#import <UIKit/UIKit.h>
@class XTransparentModel;
NS_ASSUME_NONNULL_BEGIN


@interface XTransparentModel : NSObject

@property (copy, nonatomic) NSString *icon;
@property (copy, nonatomic) NSString *name;
@property (copy, nonatomic) NSString *number;


@end


@interface QYCLA_XZTransparentPopView : UIView

@property (strong, nonatomic) NSArray *data;

@property (copy, nonatomic) NSString *qyParm_title_img_url;
@property (copy, nonatomic) NSString *qyParm_btn_img_url;

@property (copy, nonatomic) NSString *qyParm_btn_href;

@property (copy, copy) void(^touchBlock)(void);

- (void)setModelData:(NSArray<XTransparentModel *> *)data;
@end

NS_ASSUME_NONNULL_END
