
#define COLUMN_COUNT  3
#define ITEM_HEIGHT   kScaleWidth(40)
#define LINE_SPACING   5

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_ReportTypeView;
@protocol YZEReportTypeViewDelegate <NSObject>

- (void)qyFunc_reportTypeViewDidSelectReportType:(NSString *)qyParm_reportType;

@end

@interface QYCLA_ReportTypeView : UIView

@property (nonatomic, strong) NSArray *qyParm_reportArray;

+ (instancetype)qyFunc_reportTypeViewWithDelegate:(id <YZEReportTypeViewDelegate>)delegate qyParm_isFenghao:(BOOL)qyParm_isFenghao;

@property(nonatomic, assign) NSInteger qyParm_lineCount;

@end

NS_ASSUME_NONNULL_END
