
#import "QYCLA_YZESkillSharingEmptyCell.h"

@implementation QYCLA_YZESkillSharingEmptyCell

- (void)awakeFromNib {
    [super awakeFromNib];
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    [_qyParm_emptyImg setImage:kListNullImage];

}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end
