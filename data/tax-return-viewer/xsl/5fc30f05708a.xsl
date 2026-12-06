<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="ttkthue_"/>
        <xsl:param name="ghuchuTK_"/>
        <xsl:param name="mauTBao"/>
        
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
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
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
            </td><td/>					
        </tr>
    </xsl:template><xsl:template name="tkhaiHeader-01HKNN">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
       
	
        <div class="header_div">			
            <table class="tb_header">						
                <xsl:call-template name="BieuNguDatNuoc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="ttkthue_" select="$ttkthue"/>
                    <xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
                </xsl:call-template>
                <tr>
                    <td class="align-c">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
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
                <tr>
                    <td>
                        <br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <b>[04] Tên Hãng hàng không nước ngoài:</b>: <xsl:value-of select="$tkchinh/ct04"/>
                                </td>
                            </tr>		
                            <tr>
                                <td colspan="3">
                                    <b>[05] Nước cư trú:</b>: <xsl:value-of select="$tkchinh/ct05"/>
                                </td>
                            </tr>			
                            <tr>
                                <td colspan="3">
                                    <b>[06] Địa chỉ trụ sở chính tại nước ngoài: </b>: <xsl:value-of select="$tkchinh/ct06"/>
                                </td>
                            </tr>							
                            <tr>
                                <td colspan="3">
                                    <b>[07] Tên văn phòng/đại lý tại Việt Nam:</b> 
                                    <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>[08] Mã số thuế: </b>
                                    <xsl:value-of select="$ttkthue/NNT/mst"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[09] </b> Địa chỉ văn phòng/đại lý tại Việt Nam: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[10]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
                                </td>
                                <td colspan="2">
                                    <b>[11]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[12] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                                </td>
                                <td>
                                    <b>[13] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
                                </td>
                                <td>
                                    <b>[14]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
                                </td>
                            </tr>
                            <xsl:if test="$ttkthue/DLyThue">	
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[15] Tên đại lý thuế (nếu có): </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[16] Mã số thuế: </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[17]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[18]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                                    </td>
                                    <td colspan="2">
                                        <b>[19] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[20]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[21]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[22]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[23] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                                    </td>
                                    <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                                    </td>
                                </tr>
                            </xsl:if>
                            <xsl:if test="not($ttkthue/DLyThue)">	
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[15] Tên đại lý thuế (nếu có): </b>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[16] Mã số thuế: </b>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[17]</b> Địa chỉ: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[18]</b> Quận/Huyện: 
                                    </td>
                                    <td colspan="2">
                                        <b>[19] </b>Tỉnh/Thành phố:
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[20]</b> Điện thoại:
                                    </td>
                                    <td>
                                        <b>[21]</b> Fax: 
                                    </td>
                                    <td>
                                        <b>[22]</b> E-mail: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[23] </b> Hợp đồng đại lý thuế: Số  
                                    </td>
                                    <td colspan="2"> Ngày: 
                                    </td>
                                </tr>
                            </xsl:if>
                        </table>
                    </td>
                </tr>
						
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày 6/11/2013 của Bộ Tài chính'"/>
<xsl:variable name="ghiChuPL1" select="'(Dành cho vận tải hàng không quốc tế, kèm theo Tờ khai mẫu số 01/HKNN)'"/>
<xsl:variable name="ghiChuPL2" select="'(Dành cho trường hợp hoán đổi/ chia chỗ trong vận tải hàng không quốc tế, kèm theo Tờ khai mẫu số 01/HKNN)'"/>
		 <xsl:call-template name="tkhaiHeader-01HKNN">
		<xsl:with-param name="mauTKhai" select="'01/HKNN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div"> 
<div class="content">
				<div class="align-r">
					<i>Đơn vị tiền: Đồng Việt Nam </i>
				</div>

					<table class="tkhai_table">
							<tr class="tkhaiheader">
								   <td>STT</td>
								   <td>Chỉ tiêu</td>
								   <td> Mã chỉ tiêu</td>
								   <td>Số phát sinh quý này</td>
								   <td>Mã chỉ tiêu</td>
								   <td>Số lũy kế năm</td>
							</tr>
							<tr>
								   <td class="align-c">I</td>
								   <td>Tổng doanh thu  [24]=[26]+[27]+[28]</td>
								   <td class="align-c">[24]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
								   <td class="align-c">[25]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
							</tr>
							<tr>
								   <td class="align-c">1</td>
								   <td>Doanh thu bán vé hành khách</td>
								   <td class="align-c">[26]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
								   <td class="align-c"/>
								   <td class="align-c"/>
							</tr>
							<tr>
								   <td class="align-c">2</td>
								   <td>Doanh thu bán vận đơn hàng không</td>
								   <td class="align-c">[27]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/></td>
								   <td class="align-c"/>
								   <td class="align-c"/>
							</tr>
							<tr>
								   <td class="align-c">3</td>
								   <td>Doanh thu khác</td>
								   <td class="align-c">[28]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/></td>
								   <td class="align-c"/>
								   <td class="align-c"/>
							</tr>
							<tr>
								   <td class="align-c">II</td>
								   <td>Các khoản giảm trừ doanh thu [29]=[30]+[31]</td>
								   <td class="align-c">[29]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/></td>
								   <td class="align-c"/>
								   <td class="align-c"/>
							</tr>
							<tr>
								   <td class="align-c">1</td>
								   <td>Các khoản thu hộ</td>
								   <td class="align-c">[30]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30)"/></td>
								   <td class="align-c"/>
								   <td class="align-c"/>
							</tr>
							<tr>
								   <td class="align-c">2</td>
								   <td>Chi hoàn do khách hàng trả lại vé</td>
								   <td class="align-c">[31]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct31)"/></td>
								   <td class="align-c"/>
								   <td class="align-c"/>
							</tr>
							<tr>
								   <td class="align-c">III</td>
								   <td>Doanh thu chịu thuế TNDN [32]=[24]-[29]</td>
								   <td class="align-c">[32]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32)"/></td>
								   <td class="align-c">[33]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct33)"/></td>
							</tr>
							<tr>
								   <td class="align-c">IV</td>
								   <td>Tỷ lệ (%) thuế thu nhập doanh nghiệp tính trên doanh thu chịu thuế</td>
								   <td class="align-c">[34]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct34)"/></td>
								   <td class="align-c"/>
								   <td class="align-c"/>
							</tr>
							<tr>
								   <td class="align-c">V</td>
								   <td>Thuế thu nhập doanh nghiệp phát sinh trong kỳ [35]=[32]x[34]</td>
								   <td class="align-c">[35]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct35)"/></td>
								   <td class="align-c"/>
								   <td class="align-c"/>
							</tr>
							<tr>
								   <td class="align-c">VI</td>
								   <td>Số thuế miễn, giảm theo Hiệp định trong kỳ</td>
								   <td class="align-c">[36]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct36)"/></td>
								   <td class="align-c">[37]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct37)"/></td>
							</tr>
							<tr>
								   <td class="align-c">VII</td>
								   <td>Số thuế phải nộp trong kỳ [38]=[35]-[36]</td>
								   <td class="align-c">[38]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct38)"/></td>
								   <td class="align-c">[39]</td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct39)"/></td>
							</tr>	
					</table>
 </div>	
      </div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
	
	
	</xsl:template>		
</xsl:stylesheet>