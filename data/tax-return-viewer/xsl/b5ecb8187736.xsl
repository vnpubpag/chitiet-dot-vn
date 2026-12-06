<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader-pl02-1-dk">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<!-- mới -->
				<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<b>PHỤ LỤC</b>
					</td>
					<td style="width:17% vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>(<i>
									<xsl:value-of select="$moTaBieuMau"/>
								</i>)
                    </div>
						</div>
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
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL1"/>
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
<tr>
				        
						<td colspan="3" class="align-c"><b>[01]</b> Dầu thô: [ <xsl:if test="$tkchinh/Header/LoaiDauKhi/ct01 = 'true' or $tkchinh/Header/LoaiDauKhi/ct01 = '1' "> X </xsl:if>]     
                       <b> [02]</b> Condensate: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct02 = 'true' or $tkchinh/Header/LoaiDauKhi/ct02 = '1' "> X </xsl:if>]      
                       <b>  [03]</b> Khí thiên nhiên: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct03 = 'true' or $tkchinh/Header/LoaiDauKhi/ct03 = '1'"> X </xsl:if>]  </td>  
				</tr>
				<tr>
					<td class="align-c" colspan="3">
						<b>[04]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<b>[05] Tên người nộp thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>

				</tr>
				<tr>
					<td class="align-l">
						<b>[06]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
					<xsl:if test="$ttkthue/DLyThue">					
					<tr><td colspan="3">																				
					<b>[07]</b> Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT16/donViUyQuyen= 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/Header/CT16/daiLyThue = 'true' "> X </xsl:if>]:                                 
					<xsl:if test="$tkchinh/Header/CT16/donViUyQuyen = 'true' ">												
					<xsl:value-of select="$tkchinh/Header/tenDonViUyQuyen"/>											
					</xsl:if>											
					<xsl:if test="$tkchinh/Header/CT16/daiLyThue = 'true' ">
					 </xsl:if>																
					 </td>					
					 </tr>
					<tr>
						<td class="align-l">
							<b>[08]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">					
				<tr>	<td colspan="3">																				
				<b>[07]</b> Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT16/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/Header/CT16/daiLyThue = 'true' "> X </xsl:if>]:                                            
				<xsl:if test="$tkchinh/Header/CT16/donViUyQuyen = 'true' ">												
				<xsl:value-of select="$tkchinh/Header/tenDonViUyQuyen"/>											
				</xsl:if>											
				<xsl:if test="$tkchinh/Header/CT16/daiLyThue = 'true' "> 
				</xsl:if>																
				</td>					
				</tr>
					<tr>
						<td class="align-l">
							<b>[08]</b> Mã số thuế: </td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số  80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>

		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL02_1_PL_DK">	
			<xsl:variable name="pl02-1-dk" select="HSoThueDTu/HSoKhaiThue/PLuc/PL02_1_PL_DK"/>
			<xsl:call-template name="tkhaiHeader-pl02-1-dk">
		<xsl:with-param name="mauTKhai" select="'02-1/PL-DK'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'SẢN LƯỢNG VÀ DOANH THU XUẤT BÁN DẦU KHÍ'"/>
<xsl:with-param name="tenPL1" select="''"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo Tờ khai quyết toán thuế tài nguyên đối với dầu khí mẫu số 02/TAIN-DK)'"/>
	  </xsl:call-template>			
					<div class="ndungtkhai_div">	
					<div class="content">
						<table class="tkhai_table">
							 <tr>
							   <td rowspan="2" class="align-c"><b>STT</b></td>
							   <td rowspan="2" class="align-c"><b>Đơn vị tính sản lượng (thùng, m3)</b></td>
							   <td colspan="2" class="align-c"><b>Khai thác dầu khí</b></td>
							   <td colspan="4" class="align-c"><b>Xuất bán dầu khí</b></td>
							   <td rowspan="2" class="align-c"><b>Ghi chú</b></td>
							 </tr>
							 <tr>
								<td class="align-c"><b>Ngày, tháng, năm</b></td>
								<td class="align-c"><b>Sản lượng</b></td>
								<td class="align-c"><b>Ngày, tháng, năm</b></td>
								<td class="align-c"><b>Sản lượng</b></td>
								<td class="align-c"><b>Giá tính thuế tài nguyên tạm tính (USD)</b></td>
								<td class="align-c"><b>Doanh thu (USD; VND)</b></td>
							</tr>
							 <tr>
							   <td class="align-c">(1)</td>
							   <td class="align-c">(2)</td>
							   <td class="align-c">(3)</td>
							   <td class="align-c">(4)</td>
							   <td class="align-c">(5)</td>
							   <td class="align-c">(6)</td>
							   <td class="align-c">(7)</td>
							   <td class="align-c">(8)</td>
							   <td class="align-c">(9)</td>
							 </tr>
							<xsl:for-each select="$pl02-1-dk/BangSLuongVaDThu/ChiTiet">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="ct2_ten"/></td>
							  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct3,'dd/mm/yyyy')"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
							   <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct5,'dd/mm/yyyy')"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
							    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
							    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
							    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>			  
							  </tr>
							</xsl:for-each>
							<tr>
								<td colspan="5" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl02-1-dk/tongCot6)"/></td>
								<td/>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl02-1-dk/tongCot8)"/></td>
								<td/>
							</tr>
						   </table>
					  </div>
					</div>
	<table style="page-break-inside: avoid;width:100%">
<tr>
<td>				
			<xsl:call-template name="tkhaiFooter"/>	
			<div>         <b><u><i>Ghi chú:</i></u> </b></div> 
			 <div>         <i>- Chỉ tiêu [05]: Tên người nộp thuế là tên người điều hành, doanh nghiệp liên doanh, công ty điều hành chung. </i></div>
			<div id="sigDiv"/>
</td>
</tr>
</table>		
		</xsl:if>
	</xsl:template>		
</xsl:stylesheet>