<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_04_TEM_TT31">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					
					<td style="width:60%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập - Tự do - Hạnh phúc</b>
						<br/>-------------------
						<br/>
					
						
					
					</td>
					<td style="width:15% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
				<td class="align-c">
				<i><xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>, ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				</tr>
				
				<tr>
					<td class="tentkhai" colspan="2">
					<br/>		
		
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
						<br/>-------------------------
					</td>
				</tr>
				
				<tr>
					<td class="align-c" colspan="2">
						
						<xsl:if test="$tkchinh/thongBaoMatChay='true' or $tkchinh/thongBaoMatChay='1'">							                             
						<input type="checkbox" checked="true"/>    Thông báo mất, cháy   
						</xsl:if>
						<xsl:if test="$tkchinh/thongBaoMatChay='false' or $tkchinh/thongBaoMatChay='0' ">							                             
						<input type="checkbox"/>    Thông báo mất, cháy   
						</xsl:if>					
					</td>
					
				</tr>
				<tr>
					<td class="align-c" colspan="2">
						
						<xsl:if test="$tkchinh/thongBaoHuy='true' or $tkchinh/thongBaoHuy='1'">							                             
						<input type="checkbox" checked="true"/>    Thông báo kết quả hủy   
						</xsl:if>
						<xsl:if test="$tkchinh/thongBaoHuy='false' or $tkchinh/thongBaoHuy='0' ">							                             
						<input type="checkbox"/>    Thông báo kết quả hủy   
						</xsl:if>					
					</td>
					
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					<br/>
					<b>Kính gửi:</b>  <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/> 
					
					</td>
				</tr>
			</table>
					
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_04_TEM_TT23">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					

				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				
				</td>
				
		</tr>
		
			<tr>
				
				<td width="35%"/>
				<td width="25%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="40%" class="align-c">
					<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b>
					<br/>
					<i> (Chữ ký số, chữ ký điện tử của người nộp thuế)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="40%" style="text-align:center"/>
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
		 <xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 93/2026/TT-BTC ngày 01 tháng 7 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_04_TEM_TT31">
		<xsl:with-param name="mauTKhai" select="'04/TEM'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<table width="100%">
			<tr>
					<td>
					<br/>
					     Tên tổ chức, cá nhân: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
			</tr>
			<tr>
					<td>
					     Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
			</tr>
			<tr>
					<td>
					     Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>, 
							<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, 
							<xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
			</tr>
			
			<tr>
					<td>
					     Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayHuyTem,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayHuyTem,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayHuyTem,'yyyy')"/>,
					<xsl:value-of select="$ttkthue/NNT/tenNNT"/> thông báo hủy/phát hiện bị mất, cháy tem điện tử thuốc lá hoặc tem điện tử rượu sản xuất để tiêu thụ trong nước như sau:
							
					</td>
			</tr>
			
			<tr>
				<td class="align-r">
					<i>Đơn vị tính: Tem</i>
				</td>
			</tr>
		</table>
			<table class="tkhai_table">		
			
				
					<tr>
						   <td class="align-c" rowspan="2"><b>STT</b></td>
						   
						   <td class="align-c" rowspan="2"><b>Ký hiệu mẫu</b></td>
						   <td class="align-c" rowspan="2"><b>Ký hiệu tem</b></td>
						   <td class="align-c" colspan="2"><b>Số lượng</b></td>	
							
					</tr>
					<tr>
					       <td class="align-c"><b>Tổng</b></td>
						   <td class="align-c"><b>Trong đó số tem đã báo cáo sử dụng thực hiện hủy</b></td>
					</tr>
					<tr>
						   <td class="align-c"><b>(1)</b></td>
						   <td class="align-c"><b>(2)</b></td>
						   <td class="align-c"><b>(3)</b></td>
						   <td class="align-c"><b>(4)</b></td>
						   <td class="align-c"><b>(5)</b></td>
													
					</tr>
					<xsl:for-each select="$tkchinh/BangHuyTem/ChiTietHuyTem">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									
									
									<td class="align-c"><xsl:value-of select="kyHieuMauTem"/></td>
									<td class="align-c"><xsl:value-of select="kyHieuTem"/></td>	
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuong_Tong)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuong_TemBCHuy)"/></td>
										
								 	
								</tr>
					</xsl:for-each>
													 
			</table>
			<table>
			<tr>
					
					<td>
					<br/>
					     Lý do huỷ: <xsl:value-of select="$tkchinh/lyDoHuy"/> 
						
					
					</td>
					
			</tr>
			<tr>
					
					<td>
					     Phương pháp hủy: <xsl:value-of select="$tkchinh/phuongPhapHuy"/> 
						
					
					</td>
					
			</tr>
			<tr>
					
					<td>
					     Lý do mất, cháy: <xsl:value-of select="$tkchinh/lyDoMatChay"/> 
						
					
					</td>
					
			</tr>
			<tr>
					
					<td>
					      Nay đơn vị thông báo với: <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/> về số tem điện tử thuốc lá hoặc tem điện tử rượu trên không còn giá trị sử dụng
						
					
					</td>
					
			</tr>
			</table>
		</div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_04_TEM_TT23"/>
		
<div id="sigDiv"/>
</td>
</tr>
</table>		


	</xsl:template>		
</xsl:stylesheet>