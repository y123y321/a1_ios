

#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomInfoModel.h"

#define ITEM_HEIGHT  kScaleWidth(52)
#define ITEM_WIDTH  kScaleWidth(52)
#define MIN_LINE_SPACE  kScaleWidth(15)
#define PADDING   kScaleWidth(15)
#define MAX_COLUMN  5


NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, YZEVoiceRoomInfoListType) {
    YZEVoiceRoomInfoListOwner,
    
    YZEVoiceRoomInfoListAdmin,
    
    YZEVoiceRoomInfoListBlack
};


@interface YZEVoiceRoomInfoListModel : NSObject

@property (nonatomic, assign) YZEVoiceRoomInfoListType type;
@property (nonatomic, copy) NSArray *qyParm_listArray;

@end

@interface QYCLA_VoiceRoomInfoListCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(YZEVoiceRoomInfoListModel *)qyParm_listModel;
@end

NS_ASSUME_NONNULL_END
