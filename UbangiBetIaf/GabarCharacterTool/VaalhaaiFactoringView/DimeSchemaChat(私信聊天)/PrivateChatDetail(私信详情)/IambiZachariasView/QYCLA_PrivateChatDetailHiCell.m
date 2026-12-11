
#import "QYCLA_PrivateChatDetailHiCell.h"

@interface QYCLA_PrivateChatDetailHiCell ()
@property (nonatomic, weak) UIImageView *qyParm_hiImageView;
@property (nonatomic, strong) QYCLA_PrivateChatDetailHiLayout *layout;
@end

static NSString *const reuseId = @"QYCLA_PrivateChatDetailHiCell";
@implementation QYCLA_PrivateChatDetailHiCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_PrivateChatDetailHiCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailHiCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    UIImageView *qyParm_hiImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_hiImageView];
    self.qyParm_hiImageView = qyParm_hiImageView;
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    
     self.layout = (QYCLA_PrivateChatDetailHiLayout *)layout;
    
    [super qyFunc_setCellDataWithLayout:layout];
    

    self.qyParm_hiImageView.image = self.layout.qyParm_hiImage;

}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_hiImageView.frame = self.layout.qyParm_hiImageLayout;
}



@end
