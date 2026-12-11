
#import "QYCLA_VoiceRoomMessageGradientCell.h"
#import "QYCLA_GradientView.h"
@interface QYCLA_VoiceRoomMessageGradientCell ()
@property (nonatomic, strong) QYCLA_VoiceRoomMessageContentLayout *layout;
@property (nonatomic, weak) QYCLA_GradientView *qyParm_bubbleView;
@property (nonatomic, weak) YYLabel *qyParm_contentLabel;
@end

static NSString *const reuseId = @"QYCLA_VoiceRoomMessageGradientCell";
@implementation QYCLA_VoiceRoomMessageGradientCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_VoiceRoomMessageGradientCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomMessageGradientCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}


- (void)qyFunc_setUpCell {
    
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tap)]];

    QYCLA_GradientView *qyParm_bubbleView = [[QYCLA_GradientView alloc] init];
    qyParm_bubbleView.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_bubbleView.qyParm_gradientColorArrays = @[kColor(0xFFA115),kColor(0xFE8524)];
    [self.contentView addSubview:qyParm_bubbleView];
    self.qyParm_bubbleView = qyParm_bubbleView;
    
    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    [qyParm_bubbleView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
}

- (void)qyFunc_tap {
    
    QYCLA_VoiceRoomMessageCommonModel *model = self.layout.model;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = model.user_id;



    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
    
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageGradientLayout *)layout {
    self.layout = layout;
    
    
    self.qyParm_contentLabel.textLayout = self.layout.qyParm_contentTextLayout;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLayout;
    
    self.qyParm_bubbleView.frame = self.layout.qyParm_bubbleLayout;
    [self.qyParm_bubbleView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
}


@end
