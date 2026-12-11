
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_SystemBaseModel;
@interface QYCLA_SystemBaseLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_containerLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_titleLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_timeLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_contentLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_refuseButtonLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_acceptButtonLayout;
@property (nonatomic, assign, readonly) CGFloat cellHeight;
@property (nonatomic, assign) CGFloat cellNewH;
@property (nonatomic, copy, readonly) NSString *title;
@property (nonatomic, copy, readonly) NSString *content;

@property (nonatomic, strong) QYCLA_SystemBaseModel *qyParm_baseModel;

- (void)qyFunc_layoutWithModel:(QYCLA_SystemBaseModel *)qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
