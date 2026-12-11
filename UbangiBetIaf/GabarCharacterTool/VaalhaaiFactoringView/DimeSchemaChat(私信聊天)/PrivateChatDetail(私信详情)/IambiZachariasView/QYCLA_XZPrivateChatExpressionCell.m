
#import "QYCLA_XZPrivateChatExpressionCell.h"

@interface QYCLA_XZPrivateChatExpressionCell ()<UIGestureRecognizerDelegate>

@property (nonatomic, strong) QYCLA_XZPrivateChatDetailExpressionLayout *layout;
@end


@implementation QYCLA_XZPrivateChatExpressionCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView  {
    QYCLA_XZPrivateChatExpressionCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZPrivateChatExpressionCell")];


    
    if (!cell) {
        cell = [[QYCLA_XZPrivateChatExpressionCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:kHMD("FIVEFIVECLAS_XZPrivateChatExpressionCell")];


    }
    
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    QYCLA_BUserBoxImageView *qyParm_photoImageView = [[QYCLA_BUserBoxImageView alloc] init];
    [self.contentView addSubview:qyParm_photoImageView];
    self.qyParm_photoImageView = qyParm_photoImageView;

}



- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    self.layout = (QYCLA_XZPrivateChatDetailExpressionLayout *)layout;
    [super qyFunc_setCellDataWithLayout:layout];
    [self.qyParm_photoImageView qyFunc_setImageWithUrl:layout.qyParm_chatModel.file.fileUrl];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_photoImageView.frame = self.layout.qyParm_photoImageViewLayout;
}
@end
