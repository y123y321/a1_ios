
#import "QYCLA_GuildCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GuildBaseModel.h"


@interface QYCLA_GuildCell()

@property(nonatomic, weak) UILabel *numLab;
@property(nonatomic, weak) UIImageView *numImg;
@property(nonatomic, weak) SDAnimatedImageView *guildImg;

@property(nonatomic, weak) UIImageView *guildTopImg;

@property(nonatomic, weak) UILabel *guildLab;

@property(nonatomic, weak) UILabel *guildIDLab;
@property(nonatomic, weak) UIImageView *titleSouceImg;
@property (strong, nonatomic) UILabel *qyParm_guildLab;

@property(nonatomic, weak) UIImageView *liveImg;
@property(nonatomic, weak) UIImageView *partyImg;
@property(nonatomic, strong) UIImageView *roomTopImg;


@end

@implementation QYCLA_GuildCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_GuildCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("cell")];

    if (!cell) {
        cell = [[QYCLA_GuildCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:kHMD("cell")];

    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
    
}

- (void)qyFunc_setUpCell {
    UILabel *numbLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelDINABoldFont(18)];
    [self.contentView addSubview:numbLab];
    
    UIImageView *numImg = [UIImageView new];
    [self.contentView addSubview:numImg];

    SDAnimatedImageView *guildImg = [SDAnimatedImageView new];
    [self.contentView addSubview:guildImg];

    UIImageView *topimg = [UIImageView new];
    [self.contentView addSubview:topimg];

    
    UILabel *guildLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    [self.contentView addSubview:guildLab];

    UILabel *idlab1 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(10)];
    idlab1.text = @"公会ID";
    idlab1.layer.cornerRadius = kScaleWidth(8);
    idlab1.layer.borderColor = kTitleColor999.CGColor;
    idlab1.layer.borderWidth = 0.5;
    idlab1.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:idlab1];

    UILabel *idlab12 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(14)];
    [self.contentView addSubview:idlab12];
    
    UIImageView *titsoruImg = [UIImageView new];
    [self.contentView addSubview:titsoruImg];

    
    UIImageView *titsoruImg2 = [UIImageView new];
    [self.contentView addSubview:titsoruImg2];
    
    UIImageView *titsoruImg3 = [UIImageView new];
    [self.contentView addSubview:titsoruImg3];

    
    
    
    UILabel *qyParm_guildLab = [UILabel new];
    qyParm_guildLab.textColor = [UIColor whiteColor];
    qyParm_guildLab.font = kGlobelMediumFont(8);
    qyParm_guildLab.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:qyParm_guildLab];
    self.qyParm_guildLab = qyParm_guildLab;

    
    
    self.guildTopImg = topimg;
    self.numLab = numbLab;
    self.numImg = numImg;
    self.guildImg = guildImg;
    self.guildLab = guildLab;
    self.guildIDLab = idlab12;
    self.titleSouceImg = titsoruImg;
    self.liveImg = titsoruImg3;
    self.partyImg = titsoruImg2;

    [self.contentView addSubview:self.roomTopImg];

    numImg.whc_Width(kScaleWidth(23)).whc_Height(kScaleWidth(21)).whc_CenterY(0).whc_LeftSpace(kMargin16);
    numbLab.whc_CenterToView(CGPointZero, numImg);
    guildImg.whc_SizeWH(kScaleWidth(60)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(56));
    topimg.whc_Size(kScaleWidth(61), kScaleWidth(69)).whc_CenterXToView(0, guildImg).whc_BottomSpaceEqualView(guildImg);
    
    guildLab.whc_LeftSpaceToView(kMargin16/2, guildImg).whc_CenterYToView(0, guildImg);
    
    idlab1.whc_Size(kScaleWidth(42), kScaleWidth(16)).whc_LeftSpaceEqualView(guildLab).whc_BottomSpaceEqualViewOffset(guildImg, kScaleWidth(8));
    idlab12.whc_LeftSpaceToView(5, idlab1).whc_CenterYToView(0, idlab1);
    idlab1.hidden = idlab12.hidden = true;
    
    titsoruImg.whc_Size(kScaleWidth(54), kScaleWidth(16)).whc_CenterYToView(0, guildImg).whc_RightSpace(kMargin16/2);
    
    titsoruImg2.whc_Size(kScaleWidth(53), kScaleWidth(18)).whc_CenterYToView(0, titsoruImg).whc_RightSpaceToView(2, titsoruImg);
    titsoruImg3.whc_Size(kScaleWidth(46), kScaleWidth(18)).whc_CenterYToView(0, titsoruImg).whc_RightSpaceToView(2, titsoruImg2);

    
    self.qyParm_guildLab.whc_CenterYToView(0, self.titleSouceImg).whc_LeftSpaceEqualViewOffset(self.titleSouceImg, kScaleWidth(16)).whc_RightSpaceEqualViewOffset(self.titleSouceImg, kScaleWidth(6)).whc_HeightEqualView(self.titleSouceImg);

    
    [guildImg qyFunc_cornerAllCornersWithCornerRadius:6];
    
    [self.roomTopImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(guildLab);
        make.left.equalTo(guildLab.mas_right).offset(kScaleWidth(4));
        make.width.height.offset(kScaleWidth(50));
    }];
}



- (void)cellsetDataModel:(QYCLA_GuildDetailModel *)model withIndex:(NSInteger)index{
    index ++;
    self.guildTopImg.image = [UIImage new];
    self.numImg.image = [UIImage new];

    if (index == 0) {
        self.roomTopImg.image = [UIImage new];

        self.numLab.text = @"";
    }else if (index > 3) {
        self.numLab.text = @(index).stringValue;
    
    }else{
      
        self.numLab.text = @"";
        self.numImg.image = kIMAGEMake(kstrForMat(kHMD("guild_rk"), @(index).stringValue));
        self.guildTopImg.image = kIMAGEMake(kstrForMat(@"guild_top", @(index).stringValue));
        if (index == 1) {
        }else if (index == 2){
        }else if (index == 3){
        }
    }
    
    
    if ([model.nian_du_corner_marker isEqualToString:@"activity_organization_first"]) {
        self.roomTopImg.image = [UIImage imageNamed:@"guild_room_first"];

    }else if ([model.nian_du_corner_marker isEqualToString:@"activity_organization_second"]){
        self.roomTopImg.image = [UIImage imageNamed:@"guild_room_second"];

    }else if ([model.nian_du_corner_marker isEqualToString:@"activity_organization_third"]){
        self.roomTopImg.image = [UIImage imageNamed:@"guild_room_third"];

    }else{
        self.roomTopImg.image = [UIImage new];

    }

    [self.guildImg qyFunc_setImageWithUrl:model.organization_cover placeholder:kPlaceUserImage];
//    [self.guildImg qyFunc_setImageWithUrl:model.organization_cover];
    self.guildLab.text = model.organization_name;
    [self.titleSouceImg qyFunc_setImageWithUrl:model.organization_level_icon];
    self.qyParm_guildLab.text = model.organization_level;
    

    self.partyImg.hidden = self.liveImg.hidden = true;
    if([model.subscript objectForKey:@"party_image"] && [model.subscript objectForKey:@"live_image"] ){
        NSString *part = [model.subscript objectForKey:@"party_image"];
        NSString *live = [model.subscript objectForKey:@"live_image"];
        if(part.isNotBlank){
            [self.partyImg qyFunc_setImageWithUrl:part];
            self.partyImg.whc_Width(kScaleWidth(53));
            self.partyImg.hidden = false;
        }else{
            self.partyImg.whc_Width(0);
        }


        if(live.isNotBlank){
            [self.liveImg qyFunc_setImageWithUrl:live];
            self.liveImg.hidden = false;
        }
    }


}

-(UIImageView *)roomTopImg{
    if (!_roomTopImg) {
        _roomTopImg = [[UIImageView alloc] init];
    }
    return _roomTopImg;
}
@end
