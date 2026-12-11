
#import "QYCLA_CharmRankController.h"
#import "QYCLA_CharmSonRankController.h"

@interface QYCLA_CharmRankController ()

@end

@implementation QYCLA_CharmRankController

@synthesize qyParm_segmentArrays = _qyParm_segmentArrays;

- (void)viewDidLoad {
//    self.selectColor = kColor(0xFF7FBE);
    [super viewDidLoad];
    
}

- (NSArray<QYCLA_SonRankSegmentTitleModel *> *)qyParm_segmentArrays {
    
    if (!_qyParm_segmentArrays) {
        NSString *className = NSStringFromClass([QYCLA_CharmSonRankController class]);
        QYCLA_SonRankSegmentTitleModel *daily = [QYCLA_SonRankSegmentTitleModel qyFunc_modelWithTitle:@"日榜" className:className];
        daily.category = kHMD("day");
        daily.categoryName = @"今日";
        
        QYCLA_SonRankSegmentTitleModel *weak = [QYCLA_SonRankSegmentTitleModel qyFunc_modelWithTitle:@"周榜" className:className];
        weak.category = kHMD("week");
        weak.categoryName = @"本周";
        
        QYCLA_SonRankSegmentTitleModel *month = [QYCLA_SonRankSegmentTitleModel qyFunc_modelWithTitle:@"月榜" className:className];
        month.category = kHMD("month");
        month.categoryName = @"当月";

        QYCLA_SonRankSegmentTitleModel *yesterday = [QYCLA_SonRankSegmentTitleModel qyFunc_modelWithTitle:@"昨日" className:className];
        yesterday.category = kHMD("yesterday");
        yesterday.categoryName = @"昨日";

        QYCLA_SonRankSegmentTitleModel *lastWeak = [QYCLA_SonRankSegmentTitleModel qyFunc_modelWithTitle:@"上周" className:className];
        lastWeak.category = kHMD("lastweek");
        lastWeak.categoryName = @"上周";
        
        QYCLA_SonRankSegmentTitleModel *lastmonth = [QYCLA_SonRankSegmentTitleModel qyFunc_modelWithTitle:@"上月" className:className];
        lastmonth.category = kHMD("lastmonth");
        lastmonth.categoryName = @"上月";
        
        daily.subcategories = @[yesterday];
        weak.subcategories = @[lastWeak];
        month.subcategories = @[lastmonth];
        
        if(self.room_id.isNotBlank){
            _qyParm_segmentArrays = @[daily, yesterday, weak,lastWeak];
        }else{
            _qyParm_segmentArrays = @[daily, yesterday, weak];
        }
    }
    return _qyParm_segmentArrays;
}

- (UIView *)listView{
    return self.view;
}
@end
