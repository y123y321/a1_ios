
#import "QYCLA_FansteamRankCell.h"
#import "QYCLA_FansteamModel.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_FansteamRankCell()



@end

@implementation QYCLA_FansteamRankCell

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
        self.selectionStyle = UITableViewCellSelectionStyleNone;
    }
    return self;
}

- (void)setupUI {
    QYCLA_FansteamPeopleView *view = [QYCLA_FansteamPeopleView new];
    [self.contentView addSubview:view];
    self.mainView = view;
    [view whc_AutoSize:0 top:0 right:0 bottom:0];
}

- (void)cellSetDataModel:(WQWFansListModel *)model withIndex:(NSInteger)index{
    [self.mainView viewsetDataModel:model];
    if (index < 3) {
        self.mainView.rankLab.text = @"";


        NSString *str = [NSString stringWithFormat:@"fansteam_rank%@",@(index+1).stringValue];
        [self.mainView.rankImg setImage:kIMAGEMake(str)];
    }else{
        [self.mainView.rankImg setImage:[UIImage new]];
        self.mainView.rankLab.text = @(index+1).stringValue;
    }
}

@end
