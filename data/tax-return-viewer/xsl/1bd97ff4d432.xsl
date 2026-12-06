<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_03_TB_DVHT">
		<xsl:param name="mauTKhai"/>
		<div class="header_div">
			
			<div style="text-align:right"><b>Mẫu số: <xsl:value-of select="$mauTKhai"/></b></div><br/>
			
			<table style="width:100%">
				<tr>
					<td style="width:40%;text-align:center">
							<b><xsl:value-of select="$ttkthue/NNT/tenNNT"/></b>
							<br/>────────────<br/>
					</td>
					<td style="width:60%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>────────────<br/>
					</td>
				</tr>
				<tr>
					<td style="text-align:center">
						<xsl:if test="$tkchinh/so_ThongBao">									
                            Số: <xsl:value-of select="$tkchinh/so_ThongBao"/>
						</xsl:if>
					</td>
					<td style="text-align:center">
							<i>
								Ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'dd')"/>								
                                tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'mm')"/> năm 
                                <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'yyyy')"/>
							</i>
					</td>
				</tr>
			</table>
		</div><br/>
	</xsl:template>
 <xsl:template name="tkhaiFooter_03_TB_DVHT">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/>
		<div class="footer_div">
			<table>
				<tr>
					<td style="width:50% "/>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy">
						<td style="width:50%;text-align:center">
						<b>ĐƠN VỊ HỢP THÀNH CHỊU TRÁCH NHIỆM KÊ KHAI<br/>hoặc ĐẠI DIỆN HỢP PHÁP CỦA ĐƠN VỊ HỢP THÀNH
						<br/>CHỊU TRÁCH NHIỆM KÊ KHAI</b><br/>
						<i>(Ký, ghi rõ họ tên và đóng dấu (nếu có))</i>
						</td>
					</xsl:if>
					<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
						<td style="width:50%;text-align:center"/>
					</xsl:if>
				</tr>
				<tr>
					<td style="width:50%"/>
					<td style="width:50%;text-align:center">
					<br/>
					<br/>					
						<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
			<xsl:call-template name="tkhaiHeader_03_TB_DVHT">
				<xsl:with-param name="mauTKhai" select="'03/TB-ĐVHT'"/>
			</xsl:call-template>
	    
		<div style="padding-top: 6pt;text-align:center"><b>THÔNG BÁO<br/> 
		Đơn vị hợp thành đã nộp Tờ khai thông tin theo Quy định về thuế tối thiểu toàn cầu tại nước có Hiệp định giữa nhà chức trách có thẩm quyền về trao đổi thông tin theo quy định thuế tối thiểu toàn cầu có hiệu lực với Việt Nam</b><br/>
		Năm tài chính báo cáo: Năm <xsl:value-of select="$kyKKhai"/> Từ <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/> Đến <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/>
		</div><br/>
		
		<div style="width:100%;padding-top: 6pt;text-align:center">Kính gửi: <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/></div><br/>
		
		<div style="padding-top: 6pt">          <b>1. Tên đơn vị hợp thành chịu trách nhiệm kê khai: </b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/></div>
		
		<div style="padding-top: 6pt;text-align:justify">          <b>2. Mã số thuế được cấp theo quy định thuế tối thiểu toàn cầu: </b> <xsl:value-of select="$ttkthue/NNT/mst"/></div>
		
		<div style="padding-top: 6pt">          <b>3. Địa chỉ trụ sở chính: </b> <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>, <xsl:value-of select="$ttkthue/NNT/tenXaNNT"/>, <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></div>
		
		<div style="padding-top: 6pt;text-align:justify">          <b>4. Đơn vị hợp thành đã nộp Tờ khai thông tin theo Quy định về thuế tối thiểu toàn cầu tại nước có Hiệp định giữa nhà chức trách có thẩm quyền về trao đổi thông tin theo Quy định về thuế tối thiểu toàn cầu có hiệu lực với Việt Nam:</b></div>
		
		<div style="padding-top: 6pt">          <b>4.1. Tên đơn vị hợp thành: </b> <xsl:value-of select="$tkchinh/ten_DVHTNop"/></div>
		
		<div style="padding-top: 6pt">          <b>4.2: Mã số thuế được cấp tại Việt Nam (nếu có): </b> <xsl:value-of select="$tkchinh/mst_DVHTNop"/></div>
		
		<div style="padding-top: 6pt">          <b>4.3. Quốc gia cư trú: </b> <xsl:value-of select="$tkchinh/ten_QuocGiaCuTru"/></div>		
		
		<div style="padding-top: 6pt;text-align:justify">          <xsl:value-of select="$ttkthue/NNT/tenNNT"/> cam kết về tính chính xác, trung thực và hoàn toàn chịu trách nhiệm trước pháp luật về nội dung của văn bản này.</div>
		
		<xsl:call-template name="tkhaiFooter_03_TB_DVHT"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
	
</xsl:stylesheet>