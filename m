Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250170;
	b=xSKL5hNy9K6fAB8XCkxExKz5VgVHI+HXH4Jpsvuvy5XZ7bKI99SDlBT62BVZUvnlteHx
	 qzDznKaNQJOQr1/bSoA2MKVvmicTwaYsSYjzTUYoM1OFdZW57uDkozbefrgsjqIOyrKjT
	 m4iFmkNEHcihNFw+5xdSeGGu1qQqJBQbFGKyk62diDVSPZ8JKlc4aJ5krDuVhu7QWjnAq
	 HstQfQIS9wKM/aGKCIqgwcekjIgGRRuIfnlAgBNbeNPsrI/oJp3XzG/6f/z+Nn4wT/GEz
	 QhsqnCnqM1/cwaj+PbuyAaBQ7Mor+xwM2GFjNILlzdEO5op9PSD86z7a0jy/9NxNQqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=myldf61y7RJwSxRFVaDN/H6DBgJO9zlYrAoK4GEQdQc=;
	b=kk1vln5RFcv5f4QsaCPWT9yJt9Ct2st4FjD2LKGE5wERFGJfdy+bauWNRCqbUDqpdBqx
	 BjBcLcL3H5B+8Mdd8DseqOqDYw0L+0ErqKlfueyYFluNTaiHAUGThItAnaUZlY7iaw0gu
	 BEDK+GNPQcgMAnwKkhEDBVus6DcLMh+LvDrvgyDISnhCBkfZCSv+LSzmez2h0A5GdIJ68
	 k3yIFdUh076XdjwJdK4DLjPUCL0SyTlitkY++41l1roSZVdKO5DnB3i+Vf0odWin0kG2l
	 29ohjNj0v0IUSIheivCOh41zvwRkjZh37HlXwPKnENpN6uJlPDQ6FO2dKUJn0rrPIWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VmR6hcMc;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917CF606A322
	for <nova-gpu@lists.linux.dev>; Wed,  2 Dec 2026 22:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VmR6hcMc
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so8414334f8f.1
        for <nova-gpu@lists.linux.dev>; Wed, 02 Dec 2026 14:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796250168; x=1796854968; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myldf61y7RJwSxRFVaDN/H6DBgJO9zlYrAoK4GEQdQc=;
        b=VmR6hcMcrOg84qZGVy3V+nnr9v7vGzGApSb042kNwJ+oXJleSOqUzdrJaFhk1sNRpC
         UYDpgOj8S96cMM2wMdtmqlwFRPyANYwjGxOy+uwI68f49fUMqIbSeHA1p5GwdYyCPk8a
         LqTCxERL9VXbQbNhGrlkD2HVJK6qykuGbsZChoty/ahJ12G3Abt8QR0iznVZnymg3R8D
         0+KrmGrSZfTOVCJUcgj4owbzCMCojgP7aBPvc/rc7EGunRxFNQcOtDsY64h6hCLjNkMI
         ppXQ+Q/sdqrbdRq249+8Kh4qHqp8GMpGiQ9s8aYMK57gwo1nWmBMa/kCm6DLvXn4H3O2
         99hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250168; x=1796854968;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=myldf61y7RJwSxRFVaDN/H6DBgJO9zlYrAoK4GEQdQc=;
        b=kAe9GDWSMTPREFA3kzxeO8p5DEMxrcXDP/teIEN0kb7gUFNNEgJHXakwrVVq/4YQf/
         ySJ8wof4i2ZM2lPuqo1hXE6v4VO6rkA6h8Lrfo0+DD+Ryt+ruYZV7XbbAcJTzEBs7zeX
         Jru00eq2WqF4p8B9joQRX+XDxyQp/FITResxOk129P9F+X+UGDQ5yqYBL/h39i9OezBY
         BTFS5SwbASfhD4GCK/WAbF+d1eU3ZXTS70dngYowuyYo5ksEcG7VLRrjeR9TmxzsAaec
         EBjFSgCCsUEZS7R9oH/1Zrn6tc0kMuviYaMbQFLow7YlGqqb8VkKMqyqfoRrtMbrr4rm
         H+PA==
X-Forwarded-Encrypted: i=1; AL+hErGwrRsR1i1XbPPLQXvwhVUadD4tqaI0o7W37RJmFXFP1cxX1BlmCog3xP+HnuZc2BJWfQWtAwzWcQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Kx/wyBvi6NCZ+Og1JIbT6ZhNUBec2P/53t5IDkqp3kpIr6HUT
	53j6zFK+xPoetR46t+eas/u1kORMJ1YPLVuKfoICrYlf+vaxVqB72HoM6BGfI3d3L+2caHDCorg
	7NNqS3BTy4q/o+mJcXw==
X-Received: from wrmt15.prod.google.com ([2002:adf:e44f:0:b0:4a3:da3d:b9a6])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:1841:b0:48e:6f76:de9d with SMTP id ffacd0b85a97d-4abb4c7ac1dmr95714269f8f.46.1796250167516;
 Wed, 02 Dec 2026 14:22:47 -0800 (PST)
Date: Wed,  2 Dec 2026 22:22:46 +0000
In-Reply-To: <20261127224928.1511382-3-xinmengs@nvidia.com>
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261127224928.1511382-1-xinmengs@nvidia.com> <20261127224928.1511382-3-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202222246.1094722-1-aliceryhl@google.com>
Subject: Re: [PATCH v4 2/5] rust: mm: add VmaRef::size() and VmaRef::pgoff()
From: Alice Ryhl <aliceryhl@google.com>
To: Simon Song <xinmengs@nvidia.com>
Cc: Alice Ryhl <aliceryhl@google.com>, dakr@kernel.org, acourbot@nvidia.com, 
	kvm@vger.kernel.org, rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev, 
	linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com, 
	yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, 
	airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, 
	boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, tmgross@umich.edu, 
	jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, 
	kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, 
	kwankhede@nvidia.com, targupta@nvidia.com, linux-kernel@vger.kernel.org, 
	zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, 
	daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, 
	jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, 
	dri-devel@lists.freedesktop.org, peter@colberg.org, 
	"Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 02:49:14PM -0800, Simon Song wrote:
> The forthcoming VFIO PCI abstraction needs VMA page offsets and byte
> lengths for mapping bounds checks. Keeping these queries on VmaRef
> confines unsafe field access to the MM abstraction and avoids repeated
> length calculations in callers.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Looks good to me!

Acked-by: Alice Ryhl <aliceryhl@google.com>

Alice
