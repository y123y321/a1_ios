
#define CELL_WIDTH  kWidth - kScaleWidth(32)

#import <Foundation/Foundation.h>
#import "QYCLA_SettingBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SettingBaseLayout : NSObject
@property (nonatomic, assign, readonly) CGRect qyParm_titleLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_detailLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_arrowLayout;
@property (nonatomic, assign) CGSize qyParm_titleSize;
@property (nonatomic, assign) CGSize qyParm_detailSize;
@property (nonatomic, assign, readonly) CGFloat cellHeight;
@property (nonatomic, strong) QYCLA_SettingBaseModel *qyParm_baseModel;

- (void)qyFunc_setLayoutWithModel:(QYCLA_SettingBaseModel *)qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
