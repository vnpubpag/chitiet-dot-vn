<?xml version="1.0" encoding="UTF-8"?>
<!-- <xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt">
<xsl:include href="../../include/TKhaiHeader.xsl"/>
 <xsl:include href="../../include/TKhaiFooter.xsl"/>    
  <xsl:include href="../../common/common.xsl"/>
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select='HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh' />
	<xsl:variable name="moTaBieuMau" select="''" />
	<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_giamthue_NQ43">	
		<xsl:variable name="pl01" select='HSoThueDTu/HSoKhaiThue/PLuc/PLuc_giamthue_NQ43' />
			<xsl:call-template name="tkhaiHeader_pluc_01_1_BK_XSBHĐC">
		<xsl:with-param name="mauTKhai"   select="'Mẫu 02'"/>
		<xsl:with-param name="moTaBieuMau"   select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL"   select="'GIẢM THUẾ THU NHẬP CÁ NHÂN THEO NGHỊ QUYẾT SỐ 43/2026/QH16'"/>
		<xsl:with-param name="ghiChuPL"   select="'(Kèm theo Tờ khai thuế TNCN của tổ chức, cá nhân thực hiện khấu trừ, khai thay, nộp thay)'"/>
	  </xsl:call-template> -->
	
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader-pluc43TNCN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPLGTGT"/>
		<xsl:param name="ghiChuPL"/>
		<xsl:variable name="kkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue"/>	
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
				
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL"/>

							
						
							
						</b>
					</td>
				</tr>
				
				<tr>					
				<td class="align-c" colspan="3">
				<i>
				<xsl:value-of select="$ghiChuPL"/>
				</i>
				</td>
				</tr>
				<!-- end -->
				<tr>
					<td class="align-c" colspan="3">
						<i>(Kèm theo Tờ khai thuế TNCN của tổ chức, cá nhân thực hiện khấu trừ, khai thay, nộp thay 
Kỳ tính thuế
: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>)</i>
					</td>
				</tr>
				
				<tr>
					<td class="align-l">
					<br/>
				
						[01] Người nộp thuế:
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l">
						[02] Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td class="align-l">
							[03] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): 
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td class="align-l">
							[04] Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[05] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td class="align-l">
							[03] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có):
						</td>
					</tr>
					<tr>
						<td class="align-l">
[04] Mã số thuế: </td>
					</tr>
					<tr>
						<td colspan="2">
							[05] Hợp đồng dịch vụ làm thủ tục về thuế: Số  
                        </td>
						<td> Ngày:
                        </td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_giamthue_NQ43">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.
</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
		<!-- <tr>
	                <td><i><b><u>Ghi chú:</u></b>Doanh nghiệp xổ số, bảo hiểm, bán hàng đa cấp kê khai toàn bộ cá nhân có phát sinh doanh thu trong năm tính thuế, không phân biệt có phát sinh khấu trừ thuế hay không phát sinh khấu trừ thuế</i></td>
					
				</tr> -->
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<!-- <xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC  ngày 6/11/2013 của  Bộ Tài chính'" /> -->
	<xsl:variable name="ghiChuPL" select="''"/>
				
      <!-- Phụ lục PL_NQ101_GTGT -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_giamthue_NQ43">	
		<xsl:variable name="pl_nq43" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_giamthue_NQ43"/>
			
		<xsl:call-template name="tkhaiHeader-pluc43TNCN">
		<xsl:with-param name="mauTKhai" select="''"/>
	<!-- 	<xsl:with-param name="moTaBieuMau"   select="$moTaBieuMau"/> -->
		<xsl:with-param name="tenPL" select="'GIẢM THUẾ THU NHẬP CÁ NHÂN THEO NGHỊ QUYẾT SỐ 43/2026/QH16'"/>
		<xsl:with-param name="ghiChuPL" select="''"/>
	  </xsl:call-template>
	  <div class="ndungtkhai_div">	
			<div class="content">
					<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Họ và tên hộ kinh doanh, cá nhân kinh doanh</b></td>
				<td class="align-c"><b>Mã số thuế/Số định danh cá nhân của hộ kinh doanh, cá nhân kinh doanh</b></td>
				<td class="align-c"><b>Nhóm ngành nghề</b></td>
				<td class="align-c"><b>Số thuế TNCN phải nộp/đã khấu trừ</b></td>
				<td class="align-c"><b>Số thuế TNCN được giảm</b></td>
				
			</tr>
			<tr>
				<td class="align-c">[06]</td>
				<td class="align-c">[07]</td>
				<td class="align-c">[08]</td>
				<td class="align-c">[09]</td>
				<td class="align-c">[10]</td>
				<td class="align-c">[11]</td>
				
			</tr>
				<xsl:for-each select="$pl_nq43/CTietGiamThue ">
					<xsl:variable name="currentRows" select="position()"/>
						<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct07"/></td>
							  <td class="align-c"><xsl:value-of select="ct08"/></td>
							  <td class="align-c"><xsl:value-of select="ct09_ten"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							 
						</tr>
				</xsl:for-each>
							<tr>
							    <td/>
								<td colspan="3" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b>[12]   <xsl:value-of select="ihtkk:formatNumber($pl_nq43/ct12)"/></b></td>
								<td class="align-r"><b>[13]   <xsl:value-of select="ihtkk:formatNumber($pl_nq43/ct13)"/></b></td>
							</tr>
							
			
		</table>
</div>
</div>
<xsl:call-template name="tkhaiFooter_giamthue_NQ43">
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