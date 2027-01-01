Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800569;
	b=S7lYM6tXM7SDkuIJFtophH1y0CWRZIZNJhntkS2QGsPYphdRPt7uAtx6VyDyO8iUTV4L
	 m5ZbwyS7fTl4ZjVXddwik+kpdFXWbGmw6S7sZbsH3qeEQg2sJYb/2KCJ8dT+ZarI+t7xT
	 92We5L/p8dAZ7EyPFcDcbqZU0zQrhnml51hOMIrsHBc+QwuZNpjyeFQIAWq4Fy8aJUQ6j
	 4kQO0c95/mjKZbzIIAnOvNsVNs1R/3UDmxGUsA3kaSpTqvL+RvByDk5qmSTVDtsGlIYh+
	 LjHS9FyemVOKHphyIhKHe/a+bdx35vYAasNJ3/C4lEu07PEafh43iFrqdOfYu4LxWVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=hFhtgzTmq3j3Gqjd21vGfVmIBL53K1IX6rgnvlVCK74=;
	b=Ym12ILGaFB6mUczXF7sENut+UBPqjiF8rBpfwa6sGP8gqIADRTWr7s32QsHKajedtSjC
	 mNv7IdbjrDwBzmau/yJejFIZBr6TJzGN97sHqnil+5u1AMUOgHDBU7WrFD5pp/YTedzUW
	 3JbUhYDnSMGdVgQDI3tWRtirD+jvH3C5xN6E2BrCZiMOkU1aShLmVrfku7+wsdIY+c60k
	 M4/KKM9EtibVGHoy+SkNeHKEFRnOcu3OiM/bu3AdQb67ICEw3WLBUFuCK8rCokE/ndSrl
	 JzitAUWi8DM9VwzrTIfk29gjj2EEWQyInN4blYfOKgkNOhQqAngwgPJfblOBevzlyLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8oeAGL2;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB0C606A31F
	for <nova-gpu@lists.linux.dev>; Fri,  1 Jan 2027 10:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8oeAGL2
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7618681f8f.1
        for <nova-gpu@lists.linux.dev>; Fri, 01 Jan 2027 02:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798800567; x=1799405367; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hFhtgzTmq3j3Gqjd21vGfVmIBL53K1IX6rgnvlVCK74=;
        b=T8oeAGL2liCamtswzRe9R9bSfrTPQlcRpD74pf0yDbPsILaOHqaYGC2HPFvNFN90PH
         gULYXF98guVYo0cxkygR4vrfpq5wXx92URXa63OYqTiBILnzVMAJTfikL/STkfVo+7sb
         IQwbZzjmXSpSXM+l9sbZL4x0fxrL+rQ7g+pHgjY9INSnzd4HMDpRphERf8hh2QcBPLu3
         uBdusDr1W9megeUijhfyL94WlDJjECSUbRU1JFOtKLcNv536YCDAx6pmZmSEFcD2JsFL
         ycWicWOefyncWp4rM6dr9TWJsqo8ClVhH32N8YYzcJVuY1I421G4BgC1DOIOAEe7E+Ef
         9uxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798800567; x=1799405367;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hFhtgzTmq3j3Gqjd21vGfVmIBL53K1IX6rgnvlVCK74=;
        b=obM0ubdFbwJepbV2ZMyerwRegqh4+4iq7aTpBVqdJpzMZUmwIue//xJtLV7ADC4MQk
         SZjtQrfj88SCIPuLrZYaSMlHG5UZ0W7/FaRDV5lo4OKY5z7fGjRnucyXbYgg6c/pRU9C
         XLn/RB3hD3Go+F/dhc1fLk4jcKLuY/0gnFG9XTu81e/ufydE3p8vEMncPDBA0WO1LDFU
         9QX8ylyR4Yvk80pk7puebd2Mvszvqh7aW+hD8vezKxAWm1K0Ev9wJ0yCfd/oGxSjVD5Y
         jWpHZ9JPWI7OvzXB4jKj0qn42vCWBULxRcvA+flVUpFh+8No/RwT5AXLe1rQG8VHYY7L
         2Www==
X-Gm-Message-State: AB4q+uEk7T3Kbs8HBTuYQlkybZ7mWBvfvWiufd1mYC/l67PE8p3QBfAm
	Od/KpEYUXvjoU2b5bVplVDuXm94prdfNCNlAKnBGBlxcLiWNKTf3mDZv
X-Gm-Gg: AZFdTZfW7OiPL70TTB0LBXLV1jyYlfOp7Cnvh3KLG0O7Qa+qhKOD9X4C702if8VZy6p
	RzMFn2zc8QpUDOb/B2x9QqgQ4bivBfZUwMW+xJXjDzOUOtvSzWZApQfLeb3yu0p33h8Xb3lmGyn
	jsB0Z1XdzRdqSNCWtCrygnZ6s8goAEKJHE+dxhmVN4FU7NvtSN7kJFrpwFVoXEjDezHiVcYSxwj
	4UGIffszrjm8yV1F6S86WIyT/i1ZFfGjgdgIF17584Euo4S8zhDfSn0D6gEHinC4TL/ytzr8+/R
	kUqVseP6iDUcnks03A/6Kdjw8fT10Q8KXUVbbAXz0ooD3ER8FoyZaTdypzVdMClIkZ/Nb8h+2sl
	Jz96CQBwe6TlWyr+vpQBsp17vhY2o5EASxsvvnTBsTxrgy92NnHKKc4rjDsUK6s3ox+Yk/n02km
	AYSOS1CXHTiMTYroVorJbLZzox1a/yfZiRz9oHEWqcXWrYJuZee/qSCytL/A6xXPXAhhw4BGTms
	G2LAIXFInL1c+jezoM9EXZmpejotkIKtFpm5xk/GzflZ8uHLxJZy5dN5bzT/EtUYBdEcBf5S/Hv
	HDbE+ESld6TPh2CbanLBhgXUo5vQk2Zbf7D8wn2JWmGxZAC0dpr/+5XPPU2zgXYUxh1pKFkqS5a
	1sN8+kvxN0prz89J+icA9p5Hshr+Qs4wXLc6HFWexwg==
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id ffacd0b85a97d-4f1515c7304mr37258578f8f.41.1798800567137;
        Fri, 01 Jan 2027 02:49:27 -0800 (PST)
Received: from [127.0.1.1] (2a01cb0007c59900b62e99fffe1db0d5.ipv6.abo.wanadoo.fr. [2a01:cb00:7c5:9900:b62e:99ff:fe1d:b0d5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm56576570f8f.39.2027.01.01.02.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:49:26 -0800 (PST)
From: Amin GATTOUT <amin.gattout@gmail.com>
Date: Fri, 01 Jan 2027 11:49:20 +0100
Subject: [PATCH] drm: nova: fix comment referencing ObjectRef
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-fix-comment-v1-1-633eebc1d9a3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDI3MDQwND3bTMCt3k/Nzc1LwSXQszs5RE8xRTk2TjFCWgjoKiVKA02LTo2Np
 aAF7/tT9dAAAA
X-Change-ID: 20270101-fix-comment-866da7d54c3d
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Maxime Ripard <mripard@kernel.org>
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 Amin GATTOUT <amin.gattout@gmail.com>
X-Mailer: b4 0.14.3

The documentation of lookup_handle() refers to an ObjectRef type which
does not exist.

The function return an ARef, so update the documentation accordingly.

Fixes: cdeaeb9dd762 ("drm: nova-drm: add initial driver skeleton")
Signed-off-by: Amin GATTOUT <amin.gattout@gmail.com>
---
 drivers/gpu/drm/nova/gem.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nova/gem.rs b/drivers/gpu/drm/nova/gem.rs
index 2a21ff8ba579..5dbbf9e97491 100644
--- a/drivers/gpu/drm/nova/gem.rs
+++ b/drivers/gpu/drm/nova/gem.rs
@@ -40,7 +40,7 @@ pub(crate) fn new(dev: &NovaDevice, size: usize) -> Result<ARef<gem::Object<Self
         gem::Object::<Self>::new(dev, aligned_size, ())
     }
 
-    /// Look up a GEM object handle for a `File` and return an `ObjectRef` for it.
+    /// Look up a GEM object handle for a `File` and return an `ARef` for it.
     #[inline]
     pub(crate) fn lookup_handle(
         file: &drm::File<NovaDriver>,

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20270101-fix-comment-866da7d54c3d

Best regards,
-- 
Amin GATTOUT <amin.gattout@gmail.com>

