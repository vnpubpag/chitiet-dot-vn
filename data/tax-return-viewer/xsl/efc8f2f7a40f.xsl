<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_pluc_01_BK_BDS">
		<xsl:param name="mauTKhai"/>
		
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<table class="ttinnnt_table" width="100%">
					<tr>
						<td class="align-c" colspan="3">
							<br/>	
							<b>PHỤ LỤC</b><br/>					
							<b>BẢNG KÊ CHI TIẾT CÁ NHÂN CHO THUÊ BẤT ĐỘNG SẢN</b>
							<br/> (Kèm theo tờ khai 01/BĐS áp dụng đối với trường hợp cá nhân khai thuế đối với hoạt động cho thuê bất động sản) 
							<br/>
							<br/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[01] Người nộp thuế: :</b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[02]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
						</td>
					</tr>
				</table>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_BK_STK">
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
					<i>(Ký, ghi rõ họ tên/ Ký điện tử)</i>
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
	</div>
	
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 18/2026/TT-BTC ngày 05/3/2026 của Bộ trưởng Bộ Tài chính))'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_BK_BDS">	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_BK_BDS"/>
			<xsl:call-template name="tkhaiHeader_pluc_01_BK_BDS">
		<xsl:with-param name="mauTKhai" select="''"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ CHI TIẾT BẤT ĐỘNG SẢN CHO THUÊ'"/>
		<xsl:with-param name="ghiChuPL" select="'( Kèm theo tờ khai 01/BĐS áp dụng đối với trường hợp cá nhân khai thuế đối với hoạt động cho thuê bất động sản)'"/>
	  </xsl:call-template>
	  
	  <div class="ndungtkhai_div">	
			<div class="content">
					<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c" rowspan="2"><b>STT</b></td>
				<td class="align-c" colspan="3"><b>Địa chỉ bất động sản cho thuê</b></td>
				<td class="align-c" colspan="2"><b>Thông tin hợp đồng cho thuê</b></td>
				<td class="align-c" rowspan="2"><b>Tổng doanh thu phát sinh trong kỳ</b></td>
				<td class="align-c" rowspan="2"><b>Doanh thu được trừ để xác định doanh thu tính thuế</b></td>
				<td class="align-c" rowspan="2"><b>Tiền phạt tiền bồi thường</b></td>
				<td class="align-c" rowspan="2"><b>Số thuế GTGT phải nộp</b></td>
				<td class="align-c" rowspan="2"><b>Số thuế TNCN phải nộp</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>Địa chỉ</b></td>
				<td class="align-c"><b>Xã/phường/đặc khu</b></td>
				<td class="align-c"><b>Tỉnh/TP</b></td>	
				<td class="align-c"><b>Tổng giá trị hợp đồng</b></td>
				<td class="align-c"><b>Thời gian cho thuê của hợp đồng</b></td>
			</tr>

			<tr>
				<td class="align-c"><b>[03]</b></td>
				<td class="align-c"><b>[04]</b></td>
				<td class="align-c"><b>[05]</b></td>
				<td class="align-c"><b>[06]</b></td>
				<td class="align-c"><b>[07]</b></td>
				<td class="align-c"><b>[08]</b></td>
				<td class="align-c"><b>[09]</b></td>
				<td class="align-c"><b>[10]</b></td>
				<td class="align-c"><b>[11]</b></td>
				<td class="align-c"><b>[12]=[09]x5%</b></td>
				<td class="align-c"><b>[13]=([09]-[10]+[11])x5%</b></td>
			</tr>
			
				<xsl:for-each select="$pl01/CTietBKeBDS">
					<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-c"><xsl:value-of select="ct04_diaChi"/></td>
							<td class="align-c"><xsl:value-of select="ct05_ten"/></td>
							<td class="align-c"><xsl:value-of select="ct06_ten"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct07)"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct08_tuNgay,'dd/mm/yyyy')"/> - <xsl:value-of select="ihtkk:stringDatetime(ct08_denNgay,'dd/mm/yyyy')"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct09)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12_soThue)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13_soThue)"/></td>
						</tr>
				</xsl:for-each>
						
			<tr>
				
				<td colspan="4" class="align-l"><b>TỔNG CỘNG</b></td>
				<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/TongCong/tongCT14)"/></b></td>
				<td/>
				<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/TongCong/tongCT15)"/></b></td>
				<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/TongCong/tongCT16)"/></b></td>
				<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/TongCong/tongCT17)"/></b></td>
				<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/TongCong/tongCT18)"/></b></td>
				<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/TongCong/tongCT19)"/></b></td>
			</tr>
			<tr>
				<td colspan="10" class="align-l"><b>Số thuế TNCN được miễn</b></td>
				<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/soThueTNCNMienCT20)"/></b></td>
			</tr>
			<tr>
				<td colspan="9" class="align-l"><b>Số thuế còn phải nộp</b></td>
				<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/SoThueConPhaiNop/soThueGTGT_ct21)"/></b></td>
				<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/SoThueConPhaiNop/soThueTNCN_ct22)"/></b></td>
			</tr>
							
			
		</table>
		<div style="padding-top: 6pt">          Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.</div>
		<br/>
</div>
</div>
<xsl:call-template name="tkhaiFooter_01_BK_STK">
	</xsl:call-template>
	</xsl:if><table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</xsl:template>		
</xsl:stylesheet>