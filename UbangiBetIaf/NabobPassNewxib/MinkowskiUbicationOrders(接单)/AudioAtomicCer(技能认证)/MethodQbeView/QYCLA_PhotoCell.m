
#import "QYCLA_PhotoCell.h"

@interface QYCLA_PhotoCell ()

@property (strong, nonatomic) QYCLA_BUserImageView *imgView;

@property (strong, nonatomic) UIImageView *playImgV;



@property (assign, nonatomic) NSInteger raduis;


@end

@implementation QYCLA_PhotoCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    _imgView = [[QYCLA_BUserImageView alloc] init];
    _imgView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:_imgView];
    
    [_imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    MJWeakSelf;
    _delImgV = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("photo_delete"))];

    _delImgV.userInteractionEnabled = true;
    
    
    [_delImgV addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        if (weakSelf.delAction) {
            weakSelf.delAction(weakSelf.photoModel);
        }
    }]];
    
    _delImgV.hidden = true;
    [self.contentView addSubview:_delImgV];
    [_delImgV mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-4);
        make.top.offset(4);
    }];
    
    
    kCornerViewBorderRadius(_imgView,kScaleWidth(12), 0, [UIColor clearColor]);
}


- (void)setPhotoModel:(QYCLA_AddPhotoModel *)photoModel {
    _photoModel = photoModel;
    _delImgV.hidden = photoModel.isAdd;
    
    if (photoModel.isAdd) {
        _imgView.image = photoModel.defaultImg;
    } else {
        [_imgView qyFunc_setImageWithUrl:photoModel.photo_wall_images];
    }
    
}
@end
