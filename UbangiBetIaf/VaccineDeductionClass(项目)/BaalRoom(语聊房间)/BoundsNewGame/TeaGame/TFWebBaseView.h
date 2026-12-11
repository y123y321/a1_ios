//
//  TFWebBaseView.h
//  QYPUCT
//
//  Created by panda on 1/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TFWebBaseView : UIView

@property (nonatomic, copy) NSString *url;
@property (nonatomic, weak) WKWebView *webView;

- (instancetype)initWithFrame:(CGRect)frame roomId:(NSString *)roomId;

@property(nonatomic, copy) void (^closeClick)(void);


@end

NS_ASSUME_NONNULL_END
