<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01_BVMT_HKD">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01] Kỳ tính thuế: </b>
						<xsl:if test="$kieuKy='M'"> 
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>
						<xsl:if test="$kieuKy='D'">Lần phát sinh 
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>	
					</td>	
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[06]</b> Tên địa điểm kinh doanh của hoạt động sản xuất kinh doanh khác tỉnh nơi đóng trụ sở kinh doanh: 
                            <xsl:value-of select="$tkchinh/Header/tenDiaDiemKD"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[06.1]</b>Mã địa điểm kinh doanh: 
                            <xsl:value-of select="$tkchinh/Header/maDiaDiemKD"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[07]</b> Địa chỉ nơi có hoạt động sản xuất kinh doanh khác tỉnh nơi đóng trụ sở kinh doanh:
					</td>
				</tr>
				<tr>
					<td>
						<b>[07.1] </b>Tỉnh/Thành phố:
                            <xsl:value-of select="$tkchinh/Header/tenTinh"/>
					</td>
					</tr>
				<tr>
					<td>
						<b>[07.2]</b> Xã/phường/đặc khu:  
                            <xsl:value-of select="$tkchinh/Header/ten_XaPhuong"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07.3]</b> Địa chỉ chi tiết:  
                            <xsl:value-of select="$tkchinh/Header/diaChi"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[08]Tổ chức/cá nhân khai, nộp thuế thay theo ủy quyền (nếu có): </b> 
                            <xsl:value-of select="$tkchinh/Header/ct07"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[09]</b>Mã số thuế:
                            <xsl:value-of select="$tkchinh/Header/ct08"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[10]</b>Văn bản ủy quyền (nếu có): Số   
                            <xsl:value-of select="$tkchinh/Header/ct09"/>
					
						ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct09_ngay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct09_ngay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct09_ngay,'yyyy')"/>
                            
					</td>
				</tr>
		
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[11] Tên đại lý thuế (nếu có): </b>
								<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[12] </b> Mã số thuế:
								<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<b>[11] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[12] Mã số thuế: </b>
						</td>
					</tr>
					
				</xsl:if>
				
			</table>
		</div>
	</xsl:template>
     
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số .... của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_01_BVMT_HKD">
		<xsl:with-param name="mauTKhai" select="'01/BVMT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
			<div class="align-l">A. KÊ KHAI THÔNG TIN TÍNH THUẾ</div>
					<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
                      <table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Tài nguyên, hàng hóa, sản phẩm</b></td>
							<td class="align-c"><b>Mã chỉ tiêu</b></td>
							<td class="align-c"><b>Đơn vị tính</b></td>
							<td class="align-c"><b>Sản lượng/ Số lượng</b></td>
							<td class="align-c"><b>Mức thuế hoặc phí BVMT</b></td>
							<td class="align-c"><b>Số thuế</b></td>
							
						</tr>
						 
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
							<td class="align-c">(7)=(5)*(6)</td>
						</tr>
						<tr>
						    <td class="align-c"><b>1</b></td>
					  
							<td class="align-l" colspan="6"><b>Khai thuế bảo vệ môi trường</b></td>
  						    
          				</tr>
						
	          				<xsl:for-each select="$tkchinh/KKhaiTBVMT/ThueBVMT/CTietThueBVMT">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
									<td class="align-c"><xsl:value-of select="ct3"/></td>
									<td class="align-c"><xsl:value-of select="ct4"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>	
								</tr>
							</xsl:for-each>	       				 
						
						<tr>
						<tr>
							
							<td class="align-c" colspan="2"><b>Tổng cộng:</b></td>
					        <td class="align-c"><b>[13]</b></td>
							<td/>
						    <td/>
						    <td/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTBVMT/ThueBVMT/tongCong)"/></b></td>
						</tr>
						    <td class="align-c"><b>2</b></td>
					  
							<td class="align-l" colspan="6"><b>Khai phí bảo vệ môi trường</b></td>
  						    
          				</tr>
						
						<xsl:for-each select="$tkchinh/KKhaiTBVMT/PhiBVMT/CTietPhiBVMT">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
									<td class="align-c"><xsl:value-of select="ct3"/></td>
									<td class="align-c"><xsl:value-of select="ct4"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
								</tr>
						</xsl:for-each>							
						<tr>
							
							<td class="align-c" colspan="2"><b>Tổng cộng:</b></td>
					          <td class="align-c"><b>[14]</b></td>
							<td/>
						    <td/>
						    <td/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTBVMT/PhiBVMT/tongCong)"/></b></td>
						</tr>
					</table>
					
				<div class="align-l">B. HỖ TRỢ THÔNG TIN NỘP THUẾ</div>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Mục</b></td>
						<td class="align-c"><b>Tiểu mục</b></td>
						<td class="align-c"><b>Số tiền</b></td>
						<td class="align-c"><b>Cơ quan thu</b></td>
						<td class="align-c"><b>Hạn nộp thuế</b></td>
						
					</tr>
					<tr>
							<td class="align-c"><b>[15]</b></td>
							<td class="align-c"><b>[16]</b></td>
							<td class="align-c"><b>[17]</b></td>
							<td class="align-c"><b>[18]</b></td>
							<td class="align-c"><b>[19]</b></td>
							<td class="align-c"><b>[20]</b></td>
							
						</tr>
					<xsl:for-each select="$tkchinh/HoTroThongTinNopThue/ChiTietThongTinNopTHue">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-c"><xsl:value-of select="ma_muc"/>-<xsl:value-of select="ten_muc"/></td>
							<td class="align-c"><xsl:value-of select="ma_tieumuc"/>-<xsl:value-of select="ten_tieumuc"/></td>
						
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTien)"/></td>
							<td class="align-c"><xsl:value-of select="ten_coquanthu"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(hanNopThue,'dd/mm/yyyy')"/></td>
						</tr>
					</xsl:for-each>
					<tr>
						
						<td colspan="3" class="align-c"><b>Tổng cộng</b></td>
						<td class="align-r"><b>[21]   <xsl:value-of select="ihtkk:formatNumber($tkchinh/HoTroThongTinNopThue/tong_sotien)"/></b></td>
						<td/>
						<td/>
						
						
					</tr>
				</table>
				</div>

		</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_TT80_HKD"/>
	
				
<div id="sigDiv"/>
</td>
</tr>
</table>	  
	</xsl:template>		
</xsl:stylesheet>