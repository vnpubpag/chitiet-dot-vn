<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_pluc_01BK_HTK">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:80%;text-align:center"/>
					<td style="width:20% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
			</table>
			<div style="width:100%;padding-top: 10pt;text-align:center">
			<b>BẢNG KÊ HÀNG TỒN KHO, MÁY MÓC, THIẾT BỊ CỦA HỘ KINH DOANH, CÁ NHÂN KINH DOANH</b>
			</div>
			
			<div style="width:100%;padding-top: 6pt;text-align:center">
			<i>(Áp dụng đối với hộ kinh doanh, cá nhân kinh doanh trong năm 2025 có mức doanh thu từ 3 tỷ đồng<br/>
			trở lên hoặc từ năm 2026 lựa chọn nộp thuế thu nhập cá nhân trên thu nhập tính thuế)</i>
			</div>
			
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01BK_HTK">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<div class="footer_div">
	<table style="width:100%">
			<tr>
				<td width="35%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td width="65%" class="align-c">
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td>
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
				<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/ Ký điện tử)</i>
				</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
				<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				<td/>
				<td class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
	</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 18/2026/TT-BTC ngày 05/3/2026 của Bộ trưởng Bộ Tài chính)'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:variable name="pl02" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_BK_HTK"/>
		<xsl:call-template name="tkhaiHeader_pluc_01BK_HTK">
		<xsl:with-param name="mauTKhai" select="'01/BK-HTK'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		</xsl:call-template>
	  
		<div style="padding-top: 6pt">          <b>[01] Tên người nộp thuế: </b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
		</div>
		
		<div style="padding-top: 6pt">          <b>[02] </b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
		</div>
		
		<div style="padding-top: 6pt;padding-bottom: 6pt;text-align: right"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
		<table class="tkhai_table" style="width:100%">
			<tr>
				<td class="align-c" rowspan="2"><b>STT</b></td>
				<td class="align-c" rowspan="2"><b>Hàng tồn kho, máy móc, thiết bị</b></td>
				<td class="align-c" rowspan="2"><b>Đơn vị tính của hàng tồn kho, máy móc, thiết bị</b></td>
				<td class="align-c" colspan="2"><b>Tồn kho tại ngày 31/12/2025</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>Số lượng</b></td>
				<td class="align-c"><b>Giá trị</b></td>
			</tr>
			<tr>
				<td class="align-c">[03]</td>
				<td class="align-c">[04]</td>
				<td class="align-c">[05]</td>
				<td class="align-c">[06]</td>
				<td class="align-c">[07]</td>
			</tr>
			<tr>
				<td class="align-c"><b>I</b></td>
				<td class="align-l" colspan="7"><b>HÀNG HÓA, SẢN PHẨM TỒN KHO</b></td>
			</tr>
			<xsl:for-each select="$pl02/HHoaSPhamTonKho/CTietHHoaSPham">
			<xsl:variable name="currentRows" select="position()"/>
			<tr>
				<td class="align-c"><xsl:value-of select="$currentRows"/></td>
				<td class="align-l"><xsl:value-of select="ct04"/></td>
				<td class="align-c"><xsl:value-of select="ct05"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct06)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct07)"/></td>
			</tr>
			</xsl:for-each>
			<tr>
				<td class="align-c"/>
				<td class="align-l"><b>Tổng cộng</b></td>
				<td class="align-c"/>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl02/HHoaSPhamTonKho/ct08)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl02/HHoaSPhamTonKho/ct09)"/></td>	
			</tr>
			<tr>
				<td class="align-c"><b>II</b></td>
				<td class="align-l" colspan="7"><b>MÁY MÓC, THIẾT BỊ</b></td>
			</tr>
			<xsl:for-each select="$pl02/MayMocThietBi/CTietMayMocThietBi">
			<xsl:variable name="currentRows" select="position()"/>
			<tr>
				<td class="align-c"><xsl:value-of select="$currentRows"/></td>
				<td class="align-l"><xsl:value-of select="ct04"/></td>
				<td class="align-c"><xsl:value-of select="ct05"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct06)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct07)"/></td>
			</tr>
			</xsl:for-each>
			<tr>
				<td class="align-c"/>
				<td class="align-l"><b>Tổng cộng</b></td>
				<td class="align-c"/>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl02/MayMocThietBi/ct10)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl02/MayMocThietBi/ct11)"/></td>	
			</tr>
			<tr>
				<td class="align-c"/>
				<td class="align-l" colspan="2"><b>Tổng cộng</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl02/ct12)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl02/ct13)"/></td>	
			</tr>
		</table>
		
		<div style="padding-top: 6pt">          Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.</div>
		<br/>
		<xsl:call-template name="tkhaiFooter_01BK_HTK"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>