<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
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
	</xsl:template><xsl:template name="tkhaiHeader_01_NTNN_NCCNN_TT89">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
        <xsl:variable name="kieuKy_">
           <xsl:value-of select="'K'"/>
       </xsl:variable>
        <div class="header_div">			
            <table class="ttinnnt_table">	
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
				</xsl:call-template>			
				<tr>
					<td class="mtatentkhai align-c">
						<div style="width:100%">
							Áp dụng đối với						
						</div>
					</td>
					<td/>
				</tr>
				<tr>
					<td class="mtatentkhai align-l">
						<div style="width:100%">
							<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/nopThayNTNN='1'">						
								[X]   Bên Việt nam khấu trừ và nộp thuế thay cho nhà thầu nước ngoài <br/>     
							</xsl:if>
							<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/nopThayNTNN='0'">							
								[ ]   Bên Việt nam khấu trừ và nộp thuế thay cho nhà thầu nước ngoài  <br/> 
							</xsl:if>	
							<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/nopThayNCCNN='1'">						
								[X]   Tổ chức kinh doanh tại Việt Nam áp dụng phương pháp tính thuế GTGT là phương pháp khấu trừ thuế khấu trừ và nộp thuế thay cho nhà cung cấp nước ngoài, cá nhân không cư trú có hoạt động kinh doanh trên nền tảng thương mại điện tử, nền tảng số khác<br/>     
							</xsl:if>
							<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/nopThayNCCNN='0'">							
								[ ]   Tổ chức kinh doanh tại Việt Nam áp dụng phương pháp tính thuế GTGT là phương pháp khấu trừ thuế khấu trừ và nộp thuế thay cho nhà cung cấp nước ngoài, cá nhân không cư trú có hoạt động kinh doanh trên nền tảng thương mại điện tử, nền tảng số khác<br/> 
							</xsl:if>							
						</div>
					</td>
					<td/>
				</tr>                 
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
                            <b>[02]</b> Lần đầu: [X]         <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">						
                            <b>[02]</b> Lần đầu: [ ]         <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
                    </td>
       
                </tr>
                
            </table>
            <br/>
            <table class="ttinnnt_table">
                <tr>
                    <td colspan="3">
                        <b>[04] Bên Việt Nam khấu trừ và nộp thuế thay/Tổ chức kinh doanh tại Việt Nam áp dụng phương pháp tính thuế GTGT là phương pháp khấu trừ thuế khấu trừ và nộp thay</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <b>[05]</b> Mã số thuế: 
                        <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                
                <xsl:if test="not($ttkthue/DLyThue)">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế</b> (nếu có): 
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[07]</b> Mã số thuế: 
                        </td>
                    </tr>
                    
                    <tr>
                        <td>
                            <b>[08] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số             Ngày:
                        </td>                        
                    </tr>
                </xsl:if>
                <xsl:if test="$ttkthue/DLyThue">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế</b> (nếu có): 
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[07] Mã số thuế: </b>
                            <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                    
                    <tr>
                        <td>
                            <b>[08] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
							             Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                        </td>
                        
                    </tr>
		
									
                </xsl:if>
                  
            </table>
        </div>
			
        <div class="giahan_div">	
            <xsl:if test="$ttkthue/TKhaiThue/giaHan">				
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
                    <table class="tb_header">
                        <tr>
                            <td>[X]Gia hạn
                            </td>
                        </tr>
                        <tr>
                            <td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
                            </td>
                        </tr>
                    </table>
                </xsl:if>
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
                    <table class="tb_header">
                        <tr>
                            <td>[]Gia hạn
                            </td>
                        </tr>							
                    </table>
                </xsl:if>
            </xsl:if>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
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
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC  ngày 30 tháng 6 năm 2026 của  Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_01_NTNN_NCCNN_TT89">
		<xsl:with-param name="mauTKhai" select="'01/NTNN, NCCNN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
			<div class="content">
				<div class="align-l"><b>I. PHẦN DÀNH CHO BÊN VIỆT NAM KHẤU TRỪ VÀ NỘP THAY THUẾ CHO NHÀ THẦU NƯỚC NGOÀI</b></div>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam </i>	</div>
				<table class="tkhai_table">
						<tr class="tkhaiheader">
							<td rowspan="2">STT</td>
							<td rowspan="2">Nội dung</td>
							<td rowspan="2">Mã số thuế của NTNN tại Việt Nam (nếu có)</td>
							<td colspan="2">Hợp đồng</td>
							<td rowspan="2">Số tiền thanh toán</td>
							<td rowspan="2">Ngày thanh toán</td>
							<td colspan="3">Thuế giá trị gia tăng (GTGT)</td>
							<td colspan="4">Thuế thu nhập doanh nghiệp (TNDN)</td>
							<td rowspan="2">Tổng số thuế phải nộp vào Ngân sách Nhà nước</td>
						 </tr>
						 <tr class="tkhaiheader">       
							<td>Số</td>
							<td>Ngày/tháng/năm</td>
							<td>Doanh thu tính thuế</td>
							<td>Tỷ lệ % để tính thuế GTGT</td>
							<td>Thuế GTGT phải nộp</td>
							<td>Doanh thu tính thuế</td>
							<td>Tỷ lệ (%) thuế TNDN</td>
							<td>Số thuế  được miễn giảm theo Hiệp định</td>
							<td>Thuế TNDN phải nộp</td>
						 </tr>     
						 <tr class="tkhaiheader">
							<td/>
							<td>(1)</td>
							<td>(2)</td>
							<td>(3)</td>
							<td>(4)</td>
							<td>(5)</td>
							<td>(6)</td>
							<td>(7)</td>
							<td>(8)</td>
							<td>(9=7x8)</td>
							<td>(10)</td>
							<td>(11)</td>
							<td>(12)</td>
							<td>[13=(10x11)-(12)]</td>
							<td>(14)=(9)+(13))</td>
						 </tr>     
						<xsl:for-each select="$tkchinh/BKThueNTNN/ThueNTNN">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct1a"/> (<xsl:value-of select="ct1b"/>)</td>
								<td class="align-l"><xsl:value-of select="ct2"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct4,'dd/mm/yyyy')"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct6,'dd/mm/yyyy')"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueGTGT/ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueGTGT/ct8)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueGTGT/ct9)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNDN/ct10)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNDN/ct11)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNDN/ct12)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNDN/ct13)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
							</tr>
						</xsl:for-each>
						<tr>
							<td/>
							<td class="align-c"><b>Tổng</b></td>
							<td/>
							<td/>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/mucI_tong_ct5)"/></td>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/mucI_tong_ct7)"/></td>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/mucI_tong_ct9)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/mucI_tong_ct10)"/></td>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/mucI_tong_ct12)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/mucI_tong_ct13)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/mucI_tong_ct14)"/></td>
						</tr>	
				</table>
				<br/>
				<div class="align-l"><b>II. PHẦN DÀNH CHO TỔ CHỨC KINH DOANH TẠI VIỆT NAM ÁP DỤNG PHƯƠNG PHÁP TÍNH THUẾ GTGT LÀ PHƯƠNG PHÁP KHẤU TRỪ THUẾ KHẤU TRỪ VÀ NỘP THAY THUẾ CHO NHÀ CUNG CẤP NƯỚC NGOÀI, CÁ NHÂN KHÔNG CƯ TRÚ CÓ HOẠT ĐỘNG KINH DOANH TRÊN NỀN TẢNG THƯƠNG MẠI ĐIỆN TỬ, NỀN TẢNG SỐ KHÁC</b></div>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam </i>	</div>
				<table class="tkhai_table">
						<tr class="tkhaiheader">
							<td rowspan="2">STT</td>
							<td rowspan="2">Nội dung</td>
							<td rowspan="2">Mã số thuế của NCCNN (nếu có)</td>
							<td colspan="2">Hợp đồng</td>
							<td rowspan="2">Số tiền thanh toán</td>
							<td rowspan="2">Ngày thanh toán</td>
							<td colspan="3">Thuế giá trị gia tăng (GTGT)</td>
							<td colspan="4">Thuế thu nhập doanh nghiệp (TNDN)</td>
							<td rowspan="2">Tổng số thuế phải nộp vào Ngân sách Nhà nước</td>
						 </tr>
						 <tr class="tkhaiheader">       
							<td>Số</td>
							<td>Ngày/tháng/năm</td>
							<td>Doanh thu tính thuế</td>
							<td>Tỷ lệ % để tính thuế GTGT</td>
							<td>Thuế GTGT phải nộp</td>
							<td>Doanh thu tính thuế</td>
							<td>Tỷ lệ (%) thuế TNDN</td>
							<td>Số thuế  được miễn giảm theo Hiệp định</td>
							<td>Thuế TNDN phải nộp</td>
						 </tr>     
						 <tr class="tkhaiheader">
							<td/>
							<td>(1)</td>
							<td>(2)</td>
							<td>(3)</td>
							<td>(4)</td>
							<td>(5)</td>
							<td>(6)</td>
							<td>(7)</td>
							<td>(8)</td>
							<td>(9=7x8)</td>
							<td>(10)</td>
							<td>(11)</td>
							<td>(12)</td>
							<td>[13=(10x11)-(12)]</td>
							<td>(14)=(9)+(13))</td>
						 </tr>
						<tr>
							<td class="align-c"><b>I</b></td>
							<td class="align-l" colspan="14"><b>Nhà cung cấp nước ngoài</b></td>
						</tr>						 
						<xsl:for-each select="$tkchinh/ThueNCCNN_CNKCT/BKThueNCCNN/ThueNCCNN">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct1a"/> (<xsl:value-of select="ct1b"/>)</td>
								<td class="align-l"><xsl:value-of select="ct2"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct4,'dd/mm/yyyy')"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct6,'dd/mm/yyyy')"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueGTGT/ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueGTGT/ct8)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueGTGT/ct9)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNDN/ct10)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNDN/ct11)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNDN/ct12)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNDN/ct13)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
							</tr>
						</xsl:for-each>
						<tr>
							<td/>
							<td class="align-c"><b>Tổng</b></td>
							<td/>
							<td/>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucI_tong_ct5)"/></td>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucI_tong_ct7)"/></td>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucI_tong_ct9)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucI_tong_ct10)"/></td>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucI_tong_ct12)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucI_tong_ct13)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucI_tong_ct14)"/></td>
						</tr>	
						<tr>
							<td class="align-c"><b>II</b></td>
							<td class="align-l" colspan="14"><b>Cá nhân không cư trú</b></td>
						</tr>						 
						<xsl:for-each select="$tkchinh/ThueNCCNN_CNKCT/BKThueCNKCT/ThueCNKCT">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct1a"/> (<xsl:value-of select="ct1b"/>)</td>
								<td class="align-l"><xsl:value-of select="ct2"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct4,'dd/mm/yyyy')"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct6,'dd/mm/yyyy')"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueGTGT/ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueGTGT/ct8)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueGTGT/ct9)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNCN/ct10)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNCN/ct11)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNCN/ct12)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThueTNCN/ct13)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
							</tr>
						</xsl:for-each>
						<tr>
							<td/>
							<td class="align-c"><b>Tổng</b></td>
							<td/>
							<td/>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucII_tong_ct5)"/></td>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucII_tong_ct7)"/></td>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucII_tong_ct9)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucII_tong_ct10)"/></td>
							<td/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucII_tong_ct12)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/ThueNCCNN_CNKCT/mucII_tong_ct13)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueNCCNN_CNKCT/mucII_tong_ct14)"/></td>
						</tr>							
				</table>				
		  </div>	
      </div>
<table style="page-break-inside: avoid;" width="100%">
<tr>
<td>	  
		<xsl:call-template name="tkhaiFooter"/>
	  <div><b><i>Ghi chú:</i></b><i>(*) Trường hợp trong kỳ tính thuế có nhiều ngành kinh doanh thì ghi chi tiết theo từng ngành kinh doanh</i></div><br/>
	  <div id="sigDiv"/>
</td>
</tr>
</table>	
	</xsl:template>		
</xsl:stylesheet>