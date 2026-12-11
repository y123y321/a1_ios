//
//  NSArray+LSAdd.h
//  Platform
//
//  Created by Lee on 2021/1/30.
//  Copyright © 2021 辛未年. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSArray (LSAdd)

/// 从数组中取对象（防止越界）
-(id _Nullable)ls_objectAtIndex:(NSInteger )index;

@end

@interface NSMutableArray (LSAdd)

-(void)ls_addObjects:(id _Nullable)object;

@end

NS_ASSUME_NONNULL_END
