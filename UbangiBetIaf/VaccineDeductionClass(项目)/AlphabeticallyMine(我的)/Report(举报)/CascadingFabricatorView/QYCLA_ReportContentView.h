
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_ReportContentView;
@protocol YZEReportContentViewDelegate <NSObject>

- (void)qyFunc_reportContentViewDidSentReportContent:(NSString *)content;

@end

@interface QYCLA_ReportContentView : UIView

@property (nonatomic, weak) id<YZEReportContentViewDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
